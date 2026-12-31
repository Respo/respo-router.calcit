import assert from "node:assert/strict";
import { execFileSync } from "node:child_process";
import { copyFileSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync } from "node:fs";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";

const root = fileURLToPath(new URL("../", import.meta.url));
const cli = process.env.CALCIT_BIN ?? "calcit";
const run = (...args) => execFileSync(cli, args, {
  cwd: root, encoding: "utf8", stdio: ["ignore", "pipe", "pipe"],
});
// These existing discovery APIs expose JSON; executable ASTs come from the CLI.
const listed = JSON.parse(run("test", "--list", "--exclude-tag", "sandbox", "--require-match", "--format", "json"));
assert.ok(listed.selected > 0, "No attached router tests selected");
assert.equal(listed.tests.length, listed.selected);
const targets = [...new Set(listed.tests.map(({ id }) => id.split("#")[0]))];
const definitions = new Map(targets.map((target) => [target,
  JSON.parse(run("query", "def", target, "--format", "json")).data]));
const scratch = mkdtempSync(path.join(root, ".calcit", "router-js-replay-"));
const snapshot = path.join(scratch, "calcit.cirru");
const original = readFileSync(path.join(root, "calcit.cirru"));
try {
  copyFileSync(path.join(root, "calcit.cirru"), snapshot);
  copyFileSync(path.join(root, "deps.cirru"), path.join(scratch, "deps.cirru"));
  mkdirSync(path.join(scratch, ".calcit"));
  symlinkSync(path.join(root, ".calcit", "modules"), path.join(scratch, ".calcit", "modules"), "dir");
  const operations = [];
  const calls = [];
  const trapTests = [];
  const allFeatures = new Set();
  listed.tests.forEach(({ id }, index) => {
    const separator = id.indexOf("#");
    const target = id.slice(0, separator);
    const name = id.slice(separator + 1);
    const def = definitions.get(target);
    const test = def.tests.find((test) => test.name === name);
    assert.ok(test?.code, `Missing test AST: ${id}`);
    const namespace = target.split("/")[0];
    const helper = `replay-attached-${index}`;
    const schemaMap = def.schema?.[0] === "{}" ? def.schema
      : def.schema?.find?.((node) => Array.isArray(node) && node[0] === "{}");
    const ownerFeatures = schemaMap?.find((node) => node[0] === ":features")?.[1]?.slice(1) ?? [];
    const ownerOpen = schemaMap?.find((node) => node[0] === ":open")?.[1] ?? null;
    ownerFeatures.forEach((f) => allFeatures.add(f));
    operations.push(["edit", "def", `${namespace}/${helper}`, "--input-format", "json-ast", "--code",
      JSON.stringify(["defn", helper, [], test.code, "&unit"])]);
    operations.push(["edit", "schema", `${namespace}/${helper}`, "--input-format", "json-ast", "--code",
      JSON.stringify([
        "Fn",
        ["->", "Unit"],
        ...(ownerFeatures.length ? [[":features", ...ownerFeatures]] : []),
        ...(ownerOpen ? [[":open", ownerOpen]] : []),
      ])]);
    if (test.tags?.includes("trap") || test.expect_trap) {
      trapTests.push({
        id,
        namespace,
        helper: helper.replace(/-/g, "_"),
        ref: `${namespace}/${helper}`,
        expectTrap: test.expect_trap || "[respo-router/",
      });
    } else {
      calls.push([`${namespace}/${helper}`]);
    }
  });
  const entry = "respo-router.format/replay-all-attached";
  operations.push(["edit", "def", entry, "--input-format", "json-ast", "--code",
    JSON.stringify(["defn", "replay-all-attached", [], ...calls, ["[]", ...trapTests.map((t) => t.ref)], "&unit"])]);
  operations.push(["edit", "schema", entry, "--input-format", "json-ast", "--code",
    JSON.stringify(["Fn", ["->", "Unit"], ...(allFeatures.size ? [[":features", ...allFeatures]] : [])])]);
  operations.push(["config", "set", "init-fn", entry]);
  operations.push(["config", "set", "reload-fn", entry]);
  const code = JSON.stringify(operations);
  const preview = JSON.parse(run(snapshot, "edit", "transaction", "--code", code, "--dry-run", "--format", "json"));
  run(snapshot, "edit", "transaction", "--code", code, "--expect-revision", preview.original_revision, "--format", "json");
  const output = path.join(scratch, "js-out");
  run("--emit-path", output, snapshot, "js");
  const generated = await import(pathToFileURL(path.join(output, "respo-router.format.mjs")).href);
  assert.equal(typeof generated.replay_all_attached, "function");
  generated.replay_all_attached();
  for (const trap of trapTests) {
    const mod = await import(pathToFileURL(path.join(output, `${trap.namespace}.mjs`)).href);
    assert.equal(typeof mod[trap.helper], "function", `Missing trap helper for ${trap.id}`);
    assert.throws(
      () => mod[trap.helper](),
      (err) => err instanceof Error && err.message.includes(trap.expectTrap),
      `Expected trap containing "${trap.expectTrap}" for ${trap.id}`
    );
  }
  console.log(`Generated JS replay passed: ${listed.selected}/${listed.selected} original attached ASTs`);
  run("--emit-path", output, "calcit.cirru", "js");
  // Browser listeners are exercised against the emitted module without opening a browser.
  const listener = await import(pathToFileURL(path.join(output, "respo-router.listener.mjs")).href);
  const core = await import(pathToFileURL(path.join(output, "calcit.core.mjs")).href);
  const parser = await import(pathToFileURL(path.join(output, "respo-router.parser.mjs")).href);
  const schema = await import(pathToFileURL(path.join(output, "respo-router.schema.mjs")).href);
  const handlers = new Map();
  globalThis.window = {
    addEventListener: (event, handler) => handlers.set(event, handler),
    removeEventListener: (event, handler) => {
      if (handlers.get(event) === handler) handlers.delete(event);
    },
  };
  globalThis.location = { pathname: "/missing", search: "?q=1", hash: "#/missing?q=1" };
  Object.defineProperty(location, "href", { get: () => `http://localhost${location.pathname}${location.search}${location.hash}` });
  const rules = core._$L_();
  const { history, hash } = core.init_tags(["history", "hash"]);
  const expected = parser.parse_address_typed("/missing?q=1", rules);
  let received;
  listener.listen_typed_$x_(rules, route => { received = route; }, history);
  handlers.get("popstate")({});
  assert.ok(core._$n__$e_(received, expected));
  received = undefined;
  await new Promise(resolve => {
    listener.listen_typed_$x_(rules, route => { received = route; resolve(); }, hash);
    handlers.get("hashchange")({});
    assert.equal(received, undefined);
  });
  assert.ok(core._$n__$e_(received, expected));
  listener.listen_$x_(rules, operation => { received = operation; }, history);
  handlers.get("popstate")({});
  assert.ok(core._$n__$e_(received, core._PCT__$o__$o_(schema.Op, core.newTag("router/route"), parser.parse_address("/missing?q=1", rules))));
  const render = await import(pathToFileURL(path.join(output, "respo-router.core.mjs")).href);
  let pushes = 0;
  let replaces = 0;
  let hashReplaces = 0;
  globalThis.location.replace = (address) => {
    hashReplaces++;
    const idx = address.indexOf("#");
    location.hash = idx >= 0 ? address.slice(idx) : `#${address}`;
  };
  globalThis.history = {
    pushState(_state, _title, address) {
      pushes++;
      const url = new URL(address, "http://localhost");
      location.pathname = url.pathname;
      location.search = url.search;
    },
    replaceState(_state, _title, address) {
      replaces++;
      const url = new URL(address, "http://localhost");
      location.pathname = url.pathname;
      location.search = url.search;
    },
  };
  const legacy = address => parser.parse_address(address, rules);
  const typed = address => parser.parse_address_typed(address, rules);
  render.render_url_$x_(legacy("/one"), rules, history);
  render.render_url_typed_$x_(typed("/two?q=1"), rules, history);
  render.render_url_typed_$x_(typed("/two?q=1"), rules, history);
  assert.equal(pushes, 2);
  render.render_url_$x_(legacy("/one"), rules, history);
  assert.equal(location.pathname, "/one");
  assert.equal(pushes, 3);
  render.render_url_typed_$x_(typed("/three?q=1"), rules, hash);
  assert.equal(location.hash, "#/three?q=1");
  await new Promise(resolve => setTimeout(resolve, 10));
  render.render_url_$x_(legacy("/one"), rules, hash);
  assert.equal(location.hash, "#/one");
  const beforeSpaces = pushes;
  const spaced = typed("/?q=hello world");
  render.render_url_typed_$x_(spaced, rules, history);
  render.render_url_typed_$x_(spaced, rules, history);
  assert.equal(pushes, beforeSpaces + 1, "URL-encoded query should not create duplicate history");
  const tag = core.newTag;
  const make = core._$n__PCT__$M_;
  const numeric = make(schema.Router, tag("path"), core._$L_(), tag("query"), core._$n__$M_("n", 1));
  render.render_url_$x_(numeric, rules, history);
  const beforeNumeric = pushes;
  render.render_url_typed_$x_(typed("/?n=1"), rules, history);
  render.render_url_$x_(numeric, rules, history);
  assert.equal(pushes, beforeNumeric, "equivalent typed render should preserve legacy cache");
  const pattern = core._$L_("team", tag("id"));
  const teamRules = core._$L_(make(schema.RouteRule, tag("name"), tag("team"), tag("pattern"), pattern));
  const none = core.None ?? Object.freeze({ __enum: "calcit.core/Option", tag: "none", fields: [] });
  const routeEntry = make(schema.RouteEntry, tag("name"), tag("team"), tag("params"), core._$L_("t1"), tag("pattern"), none);
  const step = core._PCT__$o__$o_(schema.RouteStep, tag("matched"), routeEntry);
  const manual = make(schema.ParsedRouter, tag("path"), core._$L_(step), tag("query"), core._$n__$M_());
  const beforeManual = pushes;
  render.render_url_typed_$x_(manual, teamRules, history);
  render.render_url_typed_$x_(manual, teamRules, history);
  assert.equal(pushes, beforeManual + 1, "route pattern metadata should not create duplicate history");

  // Verify replace-url! and replace-url-typed! in :history and :hash modes
  const beforeReplacePushes = pushes;
  render.replace_url_$x_(legacy("/replaced-one?token=a=b=="), rules, history);
  assert.equal(pushes, beforeReplacePushes, "replace-url! must not push history");
  assert.equal(replaces, 1);
  assert.equal(location.pathname, "/replaced-one");
  assert.equal(location.search, "?token=a%3Db%3D%3D");
  render.replace_url_typed_$x_(typed("/replaced-two?q=hello world"), rules, history);
  render.replace_url_typed_$x_(typed("/replaced-two?q=hello world"), rules, history);
  assert.equal(pushes, beforeReplacePushes, "replace-url-typed! must not push history");
  assert.equal(replaces, 2, "duplicate replace-url-typed! should be deduplicated");
  assert.equal(location.pathname, "/replaced-two");

  render.replace_url_typed_$x_(typed("/hash-replaced?token=x=y=="), rules, hash);
  assert.equal(hashReplaces, 1);
  assert.equal(location.hash, "#/hash-replaced?token=x%3Dy%3D%3D");
  await new Promise(resolve => setTimeout(resolve, 10));
  render.replace_url_$x_(legacy("/hash-legacy"), rules, hash);
  assert.equal(hashReplaces, 2);
  assert.equal(location.hash, "#/hash-legacy");
  await new Promise(resolve => setTimeout(resolve, 10));

  // Verify listen-disposable! and listen-typed-disposable! teardown
  const listenerBuckets = new Map();
  globalThis.window = {
    addEventListener(event, handler) {
      if (!listenerBuckets.has(event)) listenerBuckets.set(event, new Set());
      listenerBuckets.get(event).add(handler);
    },
    removeEventListener(event, handler) {
      listenerBuckets.get(event)?.delete(handler);
    },
  };
  const fireWindowEvent = (event) => {
    for (const fn of [...(listenerBuckets.get(event) ?? [])]) fn({});
  };
  location.pathname = "/disposable-1";
  location.search = "?k=v=1";
  const disposableTypedHits = [];
  const disposableLegacyHits = [];
  const disposeTypedHistory = listener.listen_typed_disposable_$x_(
    rules,
    (route) => { disposableTypedHits.push(route); },
    history
  );
  const disposeLegacyHistory = listener.listen_disposable_$x_(
    rules,
    (op) => { disposableLegacyHits.push(op); },
    history
  );
  fireWindowEvent("popstate");
  assert.equal(disposableTypedHits.length, 1);
  assert.equal(disposableLegacyHits.length, 1);
  disposeTypedHistory();
  disposeTypedHistory(); // idempotent double disposal
  disposeLegacyHistory();
  fireWindowEvent("popstate");
  assert.equal(disposableTypedHits.length, 1, "disposed listen-typed-disposable! must stop receiving popstate");
  assert.equal(disposableLegacyHits.length, 1, "disposed listen-disposable! must stop receiving popstate");

  // Verify progressive <a href> link click interception (plain left-click vs modified/non-left clicks)
  const containerMod = await import(pathToFileURL(path.join(output, "respo-router.comp.container.mjs")).href);
  const respoSchema = await import(pathToFileURL(path.join(output, "respo.schema.mjs")).href);
  const makeEvent = (overrides = {}, nativeOverrides = {}) => {
    let prevented = false;
    const domEv = {
      type: "click",
      defaultPrevented: false,
      button: 0,
      preventDefault() { prevented = true; this.defaultPrevented = true; },
      stopPropagation() {},
      ...nativeOverrides,
    };
    const respoEv = make(
      respoSchema.RespoEvent,
      tag("type"), tag("click"),
      tag("value"), null,
      tag("checked"), null,
      tag("original-event"), domEv,
      tag("event"), domEv,
      tag("key"), null,
      tag("code"), null,
      tag("key-code"), null,
      tag("keycode"), null,
      tag("ctrl?"), overrides.ctrl ?? false,
      tag("meta?"), overrides.meta ?? false,
      tag("alt?"), overrides.alt ?? false,
      tag("shift?"), overrides.shift ?? false,
      tag("is-composing?"), false,
      tag("msg"), null
    );
    return { respoEv, wasPrevented: () => prevented };
  };

  let navCount = 0;
  const wrappedClick = render.router_link_click((_e, _d) => { navCount++; });

  const plain = makeEvent();
  wrappedClick(plain.respoEv, () => {});
  assert.equal(plain.wasPrevented(), true, "plain left-click must call preventDefault()");
  assert.equal(navCount, 1, "plain left-click must invoke SPA navigation handler");

  for (const modKey of ["meta", "ctrl", "shift", "alt"]) {
    const modified = makeEvent({ [modKey]: true });
    wrappedClick(modified.respoEv, () => {});
    assert.equal(modified.wasPrevented(), false, `${modKey}-modified click must not preventDefault()`);
    assert.equal(navCount, 1, `${modKey}-modified click must let browser open link natively`);
  }

  const middleClick = makeEvent({}, { button: 1 });
  wrappedClick(middleClick.respoEv, () => {});
  assert.equal(middleClick.wasPrevented(), false, "middle-button click must not preventDefault()");
  assert.equal(navCount, 1, "middle-button click must not trigger SPA navigation");

  const alreadyPrevented = makeEvent({}, { defaultPrevented: true });
  wrappedClick(alreadyPrevented.respoEv, () => {});
  assert.equal(navCount, 1, "already defaultPrevented click must not trigger SPA navigation");

  const linkEl = containerMod.render_link("team", render.route_href("/team/t1234", hash), (_e, _d) => {});
  const attrsStr = JSON.stringify(linkEl);
  assert.ok(attrsStr.includes("#/team/t1234"), "render-link must render a real #/team/t1234 href");
  assert.ok(!attrsStr.includes("javascript:;"), "render-link must not emit javascript:; href");

  // Regression #127: consecutive synchronous hash writes must not leak self-navigation callbacks
  // even when the first update's zero-delay timer runs before the second hashchange event.
  const hashListeners = [];
  globalThis.window = {
    addEventListener(event, handler) {
      if (event === "hashchange") hashListeners.push(handler);
      handlers.set(event, handler);
    },
    removeEventListener(event, handler) {
      if (event === "hashchange") {
        const idx = hashListeners.indexOf(handler);
        if (idx >= 0) hashListeners.splice(idx, 1);
      }
      if (handlers.get(event) === handler) handlers.delete(event);
    },
  };
  let currentHash = "#/init";
  const taskQueue = [];
  const realSetTimeout = globalThis.setTimeout;
  globalThis.setTimeout = (fn, _delay) => {
    taskQueue.push(fn);
    return taskQueue.length;
  };
  globalThis.location = {
    pathname: "/",
    search: "",
    get hash() { return currentHash; },
    set hash(value) {
      const normalized = value.startsWith("#") ? value : `#${value}`;
      if (normalized !== currentHash) {
        currentHash = normalized;
        taskQueue.push(() => {
          for (const fn of hashListeners) fn({});
        });
      }
    },
    get href() { return `http://localhost${this.pathname}${this.search}${this.hash}`; },
    replace(value) {
      const idx = value.indexOf("#");
      this.hash = idx >= 0 ? value.slice(idx) : value;
    },
  };
  const drainTasks = () => {
    while (taskQueue.length > 0) {
      const task = taskQueue.shift();
      task();
    }
  };
  try {
    const typedCalls = [];
    const legacyCalls = [];
    listener.listen_typed_$x_(rules, (route) => { typedCalls.push(route); }, hash);
    listener.listen_$x_(rules, (op) => { legacyCalls.push(op); }, hash);

    // 1. Two consecutive legacy render-url! calls in the same task
    render.render_url_$x_(legacy("/a"), rules, hash);
    render.render_url_$x_(legacy("/b"), rules, hash);
    drainTasks();
    assert.equal(location.hash, "#/b");
    assert.equal(typedCalls.length, 0, "consecutive render-url! must not trigger listen-typed!");
    assert.equal(legacyCalls.length, 0, "consecutive render-url! must not trigger listen!");

    // 2. Two consecutive typed render-url-typed! calls in the same task
    render.render_url_typed_$x_(typed("/c"), rules, hash);
    render.render_url_typed_$x_(typed("/d"), rules, hash);
    drainTasks();
    assert.equal(location.hash, "#/d");
    assert.equal(typedCalls.length, 0, "consecutive render-url-typed! must not trigger listen-typed!");
    assert.equal(legacyCalls.length, 0, "consecutive render-url-typed! must not trigger listen!");

    // 3. Alternating legacy and typed render calls in the same task
    render.render_url_$x_(legacy("/e"), rules, hash);
    render.render_url_typed_$x_(typed("/f"), rules, hash);
    drainTasks();
    assert.equal(location.hash, "#/f");
    assert.equal(typedCalls.length, 0, "alternating render-url!/render-url-typed! must not leak");
    assert.equal(legacyCalls.length, 0, "alternating render-url!/render-url-typed! must not leak");

    // 4. Single internal hash update still suppresses itself
    render.render_url_typed_$x_(typed("/g"), rules, hash);
    drainTasks();
    assert.equal(location.hash, "#/g");
    assert.equal(typedCalls.length, 0, "single render-url-typed! must not leak");
    assert.equal(legacyCalls.length, 0, "single render-url-typed! must not leak");

    // 5. Real external hash navigation after internal updates triggers each listener once
    location.hash = "#/external";
    drainTasks();
    assert.equal(location.hash, "#/external");
    assert.equal(typedCalls.length, 1, "external hashchange must notify listen-typed! once");
    assert.equal(legacyCalls.length, 1, "external hashchange must notify listen! once");
    assert.ok(core._$n__$e_(typedCalls[0], typed("/external")));

    // 6. replace-url! / replace-url-typed! in hash mode also suppress self-navigation callbacks
    render.replace_url_$x_(legacy("/rep-a"), rules, hash);
    render.replace_url_typed_$x_(typed("/rep-b"), rules, hash);
    drainTasks();
    assert.equal(location.hash, "#/rep-b");
    assert.equal(typedCalls.length, 1, "replace-url!/replace-url-typed! must not trigger listen-typed!");
    assert.equal(legacyCalls.length, 1, "replace-url!/replace-url-typed! must not trigger listen!");

    // 7. listen-typed-disposable! in hash mode stops firing after dispose()
    const hashDispCalls = [];
    const disposeHash = listener.listen_typed_disposable_$x_(
      rules,
      (route) => { hashDispCalls.push(route); },
      hash
    );
    location.hash = "#/before-dispose";
    drainTasks();
    assert.equal(hashDispCalls.length, 1);
    disposeHash();
    location.hash = "#/after-dispose";
    drainTasks();
    assert.equal(hashDispCalls.length, 1, "disposed hash listener must not fire");
  } finally {
    globalThis.setTimeout = realSetTimeout;
  }
} finally {
  assert.deepEqual(readFileSync(path.join(root, "calcit.cirru")), original, "Canonical Snapshot changed during replay");
  // This uniquely created child contains only this run's copied Snapshot and output.
  rmSync(scratch, { recursive: true, force: true });
}

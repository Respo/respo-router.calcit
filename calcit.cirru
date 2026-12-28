
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |respo-router
  :entries $ {}
    :default $ {} (:init-fn 'respo-router.main/main!) (:reload-fn 'respo-router.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'respo-router.schema/Op
    :test $ {} (:description "|Legacy entry; use calcit test for tests") (:init-fn 'respo-router.main/main!) (:reload-fn 'respo-router.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'respo-router.schema/Op
  :files $ {}
    'respo-router.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-code-block $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-code-block (content)
            pre $ {} (:inner-text content) (:class-name style-code-block)
          :schema $ quote $ Fn String (-> respo.schema/Component)
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (store)
            let
                router $ :router store
              div
                {} (:class-name style-root)
                  :style $ {} $ :padding 16
                div
                  {} $ :class-name style-row-middle
                  img $ {}
                    :src |https://cos-sh.tiye.me/cos-up/bb4c2755050318e864b56f59145d726e-SubstractRespo.png
                    :style $ {} (:width 64) (:height 64)
                  div
                    {} $ :class-name style-row-middle
                    <> |GitHub:
                    space-x 10
                    a $ {} (:href |https://github.com/Respo/respo-router) (:inner-text |Respo/router) (:target |_blank)
                space-y 12
                div
                  {} $ :class-name style-row
                  <> |Entries:
                  space-x 16
                  div ({}) (render-link |home route-home) (render-link |team route-team) (render-link |room route-room) (render-link |search route-search) (render-link |search route-search-search) (render-link |404 route-404)
                div
                  {} $ :class-name style-row
                  <> |Dict:
                  space-x 16
                  comp-code-block $ format-cirru-edn router-rules
                div
                  {} $ :class-name style-row
                  <> |Path:
                  space-x 16
                  comp-code-block $ router->string router router-rules
                div
                  {} $ :class-name style-row
                  <> |Data:
                  space-x 16
                  comp-code-block $ format-cirru-edn router
          :schema $ quote $ Fn respo-router.schema/Store (-> respo.schema/Component)
        'render-link $ %{} 'CodeEntry
          :code $ quote $ defn render-link (guide on-click)
            a
              {}
                :style $ {} $ :margin-right 8
                :href |javascript:;
                :on $ {} $ :click on-click
              <> guide
          :schema $ quote $ Fn String
            Fn respo.schema/RespoEvent
              Fn respo-router.schema/Op $ -> Unit
              -> Unit
            -> respo.schema/Element
        'route-404 $ %{} 'CodeEntry
          :code $ quote $ defn route-404 (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path
              [] $ respo-router.schema/RouteStep :unmatched $ [] |missing
              , :query ({})
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'route-home $ %{} 'CodeEntry
          :code $ quote $ defn route-home (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path ([]) :query ({})
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'route-room $ %{} 'CodeEntry
          :code $ quote $ defn route-room (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path
              []
                respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :team :params ([] |t12345) :pattern None
                respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :room :params ([] |r1234) :pattern None
              , :query
                {} (|a 1) (|b 2)
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'route-search $ %{} 'CodeEntry
          :code $ quote $ defn route-search (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path
              [] $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :search :params ([]) :pattern None
              , :query ({})
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'route-search-search $ %{} 'CodeEntry
          :code $ quote $ defn route-search-search (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path
              []
                respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :search :params ([]) :pattern None
                respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :search :params ([]) :pattern None
              , :query ({})
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'route-team $ %{} 'CodeEntry
          :code $ quote $ defn route-team (e dispatch!)
            dispatch! $ respo-router.schema/Op :router/route $ respo-router.schema/Router :path
              [] $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :team :params ([] |t1234) :pattern None
              , :query ({})
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn respo-router.schema/Op $ -> Unit
            -> Unit
        'style-code-block $ %{} 'CodeEntry
          :code $ quote $ defstyle style-code-block
            {} $ |& $ {} (:margin 0) (:padding "|8px 12px") (:white-space :pre-wrap) (:font-family :monospace) (:background-color |#f6f7f8) (:border-radius 4)
          :schema $ quote String
        'style-codearea $ %{} 'CodeEntry
          :code $ quote $ defstyle style-codearea
            {} $ |& $ {} (:padding-right 80)
          :schema $ quote String
        'style-root $ %{} 'CodeEntry
          :code $ quote $ defstyle style-root
            {} $ |& $ {} (:display :flex) (:flex-direction :column) (:gap 8) (:box-sizing :border-box)
          :schema $ quote String
        'style-row $ %{} 'CodeEntry
          :code $ quote $ defstyle style-row
            {} $ |& $ {} (:display :flex) (:align-items :flex-start) (:gap 8)
          :schema $ quote String
        'style-row-middle $ %{} 'CodeEntry
          :code $ quote $ defstyle style-row-middle
            {} $ |& $ {} (:display :flex) (:align-items :center) (:gap 8)
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.comp.container $ :require
          respo.util.format :refer $ hsl
          respo.css :refer $ defstyle
          respo.core :refer $ defcomp div span cursor-> pre a <> img
          respo-router.format :refer $ router->string strip-sharp
          respo-router.schema :refer $ router-rules
          respo.comp.space :refer $ space-x space-y
    'respo-router.config $ %{} 'FileEntry
      :defs $ {} $ 'dev?
        %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.config
    'respo-router.core $ %{} 'FileEntry
      :defs $ {}
        '*cached-router $ %{} 'CodeEntry
          :code $ quote $ defref *cached-router None
          :schema $ quote $ Ref (Option respo-router.schema/Router)
        'render-url! $ %{} 'CodeEntry
          :code $ quote $ defn render-url! (router rules router-mode)
            assert "|last argument is router-mode" $ includes? (#{} :history :hash) router-mode
            if (calcit.js/exists? js/location)
              if
                match @*cached-router
                  (:none) true
                  (:some previous) (not= router previous)
                do
                  reset! *cached-router $ Some router
                  match router-mode
                    :hash $ let
                        current-hash $ js-ffi.contract/expect-string |location.hash js/location.hash
                        old-router $ parse-address (strip-sharp current-hash) rules
                      if (not= old-router router)
                        let
                            new-hash $ str |# $ router->string router rules
                            ignore-token $ begin-hash-ignore!
                          calcit.js/set! js/location.hash new-hash
                          js/setTimeout
                            fn () $ end-hash-ignore! ignore-token
                            , 0
                    :history $ let
                        old-address $ str js/location.pathname js/location.search
                        old-router $ parse-address old-address rules
                        new-address $ router->string router rules
                      if (not= old-router router) (js-ffi.browser/history-push-state! new-address)
                    _ $ js/console.warn "|Unknown router-mode:" router-mode
            , &unit
          :schema $ quote $ Fn respo-router.schema/Router (List respo-router.schema/RouteRule) Tag (-> Unit) (:features :js-ffi :state)
        'render-url-typed! $ %{} 'CodeEntry
          :code $ quote $ defn render-url-typed! (router rules router-mode)
            assert "|last argument is router-mode" $ includes? (#{} :history :hash) router-mode
            when (calcit.js/exists? js/location)
              let
                  target $ respo-router.format/router->string-typed router rules
                  base $ js-ffi.browser/location-href
                match router-mode
                  :hash $ let
                      current-hash $ js-ffi.contract/expect-string |location.hash js/location.hash
                      target-url $ js-ffi.shared/url-create (str |# target) base
                      target-hash $ target-url :hash
                      old-router $ respo-router.parser/parse-address-typed (strip-sharp current-hash) rules
                      target-router $ respo-router.parser/parse-address-typed (strip-sharp target-hash) rules
                    when (not= old-router target-router) (reset! *cached-router None)
                      let
                          ignore-token $ begin-hash-ignore!
                        calcit.js/set! js/location.hash target-hash
                        js/setTimeout
                          fn () $ end-hash-ignore! ignore-token
                          , 0
                  :history $ let
                      old-address $ str js/location.pathname js/location.search
                      target-url $ js-ffi.shared/url-create target base
                      target-address $ str (target-url :pathname) (target-url :search)
                      old-router $ respo-router.parser/parse-address-typed old-address rules
                      target-router $ respo-router.parser/parse-address-typed target-address rules
                    when (not= old-router target-router) (reset! *cached-router None) (js-ffi.browser/history-push-state! target-address)
                  _ $ js/console.warn "|Unknown router-mode:" router-mode
            , &unit
          :schema $ quote $ Fn respo-router.schema/ParsedRouter (List respo-router.schema/RouteRule) Tag (-> Unit) (:features :js-ffi :state)
        'use-route-tab $ %{} 'CodeEntry
          :doc "|Create a typed StateSlot<Tag> at states for managing sub-route tab state with polymorphic .get, .cursor, .set!, .update!, and .reset!."
          :code $ quote $ defn use-route-tab (states default-tab) (use-state states Tag default-tab)
          :schema $ quote $ Fn StateInput Tag
            -> $ respo.hooks/StateSlot Tag
            :generics StateInput
          :tests $ []
            %{} 'TestEntry (:name |route-tab-sandbox-lifecycle)
              :code $ quote $ let
                  sandbox $ respo.hooks/make-hook-sandbox
                  d! $ .dispatcher sandbox
                let
                    tab0 $ use-route-tab
                      respo.core/>> (.states sandbox) :main-tab
                      , :overview
                    sub0 $ use-route-tab
                      respo.core/>> (.states sandbox) :sub-tab
                      , :list
                  assert= ([] :main-tab) (.cursor tab0)
                  assert= ([] :sub-tab) (.cursor sub0)
                  assert= :overview $ .get tab0
                  assert= :list $ .get sub0
                  .set! tab0 :settings d!
                  .update! sub0
                    fn (current)
                      fn-type $ Fn Tag $ -> Tag
                      if (= current :list) :detail :list
                    , d!
                let
                    tab1 $ use-route-tab
                      respo.core/>> (.states sandbox) :main-tab
                      , :overview
                    sub1 $ use-route-tab
                      respo.core/>> (.states sandbox) :sub-tab
                      , :list
                  assert= :settings $ .get tab1
                  assert= :detail $ .get sub1
                  assert= 2 $ .dispatch-count sandbox
                  .reset! tab1 d!
                let
                    tab2 $ use-route-tab
                      respo.core/>> (.states sandbox) :main-tab
                      , :overview
                    sub2 $ use-route-tab
                      respo.core/>> (.states sandbox) :sub-tab
                      , :list
                  assert= :overview $ .get tab2
                  assert= :detail $ .get sub2
                  assert= 3 $ .dispatch-count sandbox
              :tags $ #{} :sandbox :unit
            %{} 'TestEntry (:name |route-tab-seeded-states-and-cursor)
              :code $ quote $ let
                  empty-states $ assert-type ({}) respo.schema/States
                  seeded $ assert-type
                    {} $ :main-tab $ respo.schema/state-value
                      {} $ :data $ respo.schema/state-value :settings
                    , respo.schema/States
                  default-slot $ use-route-tab (respo.core/>> empty-states :main-tab) :overview
                  seeded-slot $ use-route-tab (respo.core/>> seeded :main-tab) :overview
                  other-slot $ use-route-tab (respo.core/>> seeded :sub-tab) :list
                assert= ([] :main-tab) (.cursor default-slot)
                assert= :overview $ .get default-slot
                assert= :settings $ .get seeded-slot
                assert= :list $ .get other-slot
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.core $ :require
          respo-router.format :refer $ router->string router->string-iter strip-sharp
          respo-router.listener :refer $ begin-hash-ignore! end-hash-ignore!
          respo-router.parser :refer $ parse-address
          respo.hooks :refer $ use-state
    'respo-router.format $ %{} 'FileEntry
      :defs $ {}
        'fill-pattern $ %{} 'CodeEntry
          :code $ quote $ defn fill-pattern (acc pattern params)
            match (destruct-list pattern)
              (:none) acc
              (:some p0 ps)
                match p0
                  (String text)
                    recur (str acc |/ text) ps params
                  (Symbol _param)
                    recur
                      str acc |/ $ &list:nth params 0
                      , ps $ rest params
                  (Tag _param)
                    recur
                      str acc |/ $ &list:nth params 0
                      , ps $ rest params
          :schema $ quote $ Fn String (List respo-router.schema/RouteSegment) (List String) (-> String)
        'format-route-entry $ %{} 'CodeEntry
          :code $ quote $ defn format-route-entry (entry rules)
            match (:pattern entry)
              (:some pattern)
                fill-pattern | pattern $ :params entry
              (:none)
                match
                  pick-rule (:name entry) rules
                  (:none) (raise "|found no rule")
                  (:some rule)
                    fill-pattern | (:pattern rule) (:params entry)
          :schema $ quote $ Fn respo-router.schema/RouteEntry (List respo-router.schema/RouteRule) (-> String)
        'pick-rule $ %{} 'CodeEntry
          :code $ quote $ defn pick-rule (t-tag rules)
            match (destruct-list rules)
              (:none) None
              (:some r0 rs)
                if
                  &= t-tag $ :name r0
                  Some r0
                  recur t-tag rs
          :schema $ quote $ Fn Tag (List respo-router.schema/RouteRule)
            -> $ Option respo-router.schema/RouteRule
          :tests $ [] $ %{} 'TestEntry (:name |finds-tagged-rule)
            :code $ quote $ assert=
              Some $ respo-router.schema/RouteRule :name :team :pattern $ [] |team 'team-id
              pick-rule :team $ []
                respo-router.schema/RouteRule :name :room :pattern $ [] |room 'room-id
                respo-router.schema/RouteRule :name :team :pattern $ [] |team 'team-id
            :tags $ #{} :regression :router
        'query-value-text $ %{} 'CodeEntry
          :code $ quote $ defn query-value-text (value)
            match value
              (String text) text
              (Number n) (str n)
          :schema $ quote $ Fn respo-router.schema/QueryValue (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |formats-string-and-number)
            :code $ quote $ assert= ([] |a |42)
              [] (query-value-text |a) (query-value-text 42)
            :tags $ #{} :router :unit
        'router->string $ %{} 'CodeEntry
          :code $ quote $ defn router->string (router rules)
            let
                path $ foldl (:path router) | $ fn (acc step)
                  match step
                    (:matched entry)
                      str acc $ format-route-entry entry rules
                    (:unmatched segments)
                      str acc |/ $ .join-string segments |/
                query-str $ stringify-query $ :query router
                query-part $ if
                  &= | $ trim query-str
                  , | $ str |? query-str
              str path query-part
          :schema $ quote $ Fn respo-router.schema/Router (List respo-router.schema/RouteRule) (-> String)
          :tests $ []
            %{} 'TestEntry (:name |formats-tagged-route)
              :code $ quote $ assert |Expected-equal-values:
                &= |/team/t1234 $ router->string
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :team :params ([] |t1234) :pattern None
                    , :query $ {}
                  [] $ respo-router.schema/RouteRule :name :team :pattern $ [] |team 'team-id
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |formats-tag-parameter)
              :code $ quote $ assert= |/component/button
                router->string
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :component :params ([] |button) :pattern None
                    , :query $ {}
                  [] $ respo-router.schema/RouteRule :name :component :pattern $ [] |component :name
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |formats-404-route)
              :code $ quote $ assert |Expected-equal-values:
                &= |/missing/path $ router->string
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :unmatched $ [] |missing |path
                    , :query $ {}
                  []
              :tags $ #{} :regression :router
        'router->string-iter $ %{} 'CodeEntry
          :code $ quote $ defn router->string-iter (acc path query rules)
            if (empty? path)
              let
                  query-str $ stringify-query query
                  query-part $ if
                    &= | $ trim query-str
                    , | $ str |? query-str
                str acc query-part
              let
                  guidepost $ &list:nth path 0
                match guidepost
                  (:404 remaining)
                    str acc |/ $ .join-string remaining |/
                  (:0 t-tag)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([]) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
                  (:1 t-tag a)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([] a) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
                  (:2 t-tag a b)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([] a b) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
                  (:3 t-tag a b c)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([] a b c) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
                  (:4 t-tag a b c d)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([] a b c d) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
                  (:5 t-tag a b c d e)
                    let
                        entry $ respo-router.schema/RouteEntry :name t-tag :params ([] a b c d e) :pattern None
                        piece $ format-route-entry entry rules
                      recur (str acc piece) (rest path) query rules
          :schema $ quote $ Fn String (List respo-router.schema/RouteTuple) (Map String respo-router.schema/QueryValue) (List respo-router.schema/RouteRule) (-> String)
        'router->string-typed $ %{} 'CodeEntry
          :doc "|Format a ParsedRouter directly. Retains the query after an unmatched tail and accepts any number of typed route parameters."
          :code $ quote $ defn router->string-typed (router rules)
            let
                path $ foldl (:path router) | $ fn (acc step)
                  match step
                    (:matched entry)
                      str acc $ format-route-entry entry rules
                    (:unmatched segments)
                      str acc |/ $ .join-string segments |/
                rooted-path $ if (empty? path) |/ path
                query $ stringify-query $ :query router
              if (empty? query) rooted-path $ str rooted-path |? query
          :schema $ quote $ Fn respo-router.schema/ParsedRouter (List respo-router.schema/RouteRule) (-> String)
          :tests $ []
            %{} 'TestEntry (:name |typed-unmatched-tail-retains-query)
              :code $ quote $ let
                  rules $ [] $ respo-router.schema/RouteRule :name :team :pattern ([] |team :id)
                  address |/team/abc/tail?q=1
                assert= address $ router->string-typed (respo-router.parser/parse-address-typed address rules) rules
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |typed-path-supports-five-parameters)
              :code $ quote $ let
                  rules $ [] $ respo-router.schema/RouteRule :name :deep :pattern ([] |deep :a :b :c :d :e)
                  address |/deep/1/2/3/4/5
                assert= address $ router->string-typed (respo-router.parser/parse-address-typed address rules) rules
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |root-path-with-and-without-query)
              :code $ quote $ do
                assert= |/ $ router->string-typed
                  respo-router.parser/parse-address-typed |/ $ []
                  []
                assert= |/?q=1 $ router->string-typed
                  respo-router.parser/parse-address-typed |/?q=1 $ []
                  []
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |uses-the-matched-pattern-with-duplicate-names)
              :code $ quote $ let
                  rules $ []
                    respo-router.schema/RouteRule :name :team :pattern $ [] |old :id
                    respo-router.schema/RouteRule :name :team :pattern $ [] |team :id
                assert= |/team/abc $ router->string-typed (respo-router.parser/parse-address-typed |/team/abc rules) rules
              :tags $ #{} :regression :router
        'slash-trim-left $ %{} 'CodeEntry
          :code $ quote $ defn slash-trim-left (address)
            if (blank? address) | $ if (starts-with? address |/) (&str:slice address 1) address
          :schema $ quote $ Fn String (-> String)
        'stringify-query $ %{} 'CodeEntry
          :code $ quote $ defn stringify-query (query)
            ->
              .to-list $ keys query
              map $ fn (k)
                str k |= $ query-value-text $ .unwrap (get query k)
              .join-string |&
          :schema $ quote $ Fn (Map String respo-router.schema/QueryValue) (-> String)
          :tests $ []
            %{} 'TestEntry (:name |stringifies-empty-query)
              :code $ quote $ assert |Expected-equal-values:
                &= | $ stringify-query $ {}
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |stringifies-simple-query)
              :code $ quote $ is
                contains? (#{} |a=1&b=2 |b=2&a=1)
                  stringify-query $ {} (|a 1) (|b 2)
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |stringifies-string-query)
              :code $ quote $ assert= |q=hello
                stringify-query $ {} $ |q |hello
              :tags $ #{} :router :unit
        'strip-sharp $ %{} 'CodeEntry
          :code $ quote $ defn strip-sharp (text)
            if (starts-with? text |#) (&str:slice text 1) text
          :schema $ quote $ Fn String (-> String)
        'tuple-params $ %{} 'CodeEntry
          :code $ quote $ defn tuple-params (guidepost)
            match guidepost
              (:0 _) ([])
              (:1 _ a) ([] a)
              (:2 _ a b) ([] a b)
              (:3 _ a b c) ([] a b c)
              (:4 _ a b c d) ([] a b c d)
              (:5 _ a b c d e) ([] a b c d e)
              (:404 _)
                raise $ str "|unknown tuple:" guidepost
          :schema $ quote $ Fn respo-router.schema/RouteTuple
            -> $ List String
          :tests $ [] $ %{} 'TestEntry (:name |unwraps-guidepost-parameters)
            :code $ quote $ assert |Expected-equal-values:
              &= ([] |t1234)
                tuple-params $ respo-router.schema/RouteTuple :1 :room |t1234
            :tags $ #{} :regression :router
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.format $ :require
          calcit.test :refer $ is
    'respo-router.listener $ %{} 'FileEntry
      :defs $ {}
        '*ignore-seq $ %{} 'CodeEntry
          :code $ quote $ defref *ignore-seq 0
          :schema $ quote $ Ref Number
        '*ignored? $ %{} 'CodeEntry
          :code $ quote $ defref *ignored? false
          :schema $ quote $ Ref Bool
        'begin-hash-ignore! $ %{} 'CodeEntry
          :doc "|Mark an internal hash update in progress and return a generation token."
          :code $ quote $ defn begin-hash-ignore! ()
            let
                next-seq $ + @*ignore-seq 1
              reset! *ignore-seq next-seq
              reset! *ignored? true
              , next-seq
          :schema $ quote $ Fn (-> Number) (:features :state)
        'end-hash-ignore! $ %{} 'CodeEntry
          :doc "|Clear hashchange suppression only when token matches the latest internal hash update."
          :code $ quote $ defn end-hash-ignore! (token)
            when (= @*ignore-seq token) (reset! *ignored? false)
            , &unit
          :schema $ quote $ Fn Number (-> Unit) (:features :state)
          :tests $ []
            %{} 'TestEntry
              :name |consecutive-internal-updates-stay-ignored-until-latest-token
              :code $ quote $ let
                  t1 $ begin-hash-ignore!
                  t2 $ begin-hash-ignore!
                assert= true @*ignored?
                end-hash-ignore! t1
                assert= true @*ignored?
                end-hash-ignore! t2
                assert= false @*ignored?
            %{} 'TestEntry (:name |single-update-clears-ignored)
              :code $ quote $ let
                  t $ begin-hash-ignore!
                assert= true @*ignored?
                end-hash-ignore! t
                assert= false @*ignored?
            %{} 'TestEntry (:name |out-of-order-stale-token-is-noop)
              :code $ quote $ let
                  t1 $ begin-hash-ignore!
                  t2 $ begin-hash-ignore!
                end-hash-ignore! t2
                assert= false @*ignored?
                end-hash-ignore! t1
                assert= false @*ignored?
        'listen! $ %{} 'CodeEntry
          :code $ quote $ defn listen! (rules dispatch! router-mode)
            listen-address! rules parse-address
              fn (router)
                dispatch! $ : :router/route router
                , &unit
              , router-mode
          :schema $ quote $ Fn (List respo-router.schema/RouteRule)
            Fn *dispatch-op (-> Unit) (:features :io :js-ffi :state)
            , Tag (-> Unit) (:features :io :js-ffi :state)
        'listen-address! $ %{} 'CodeEntry
          :doc "|Register a browser listener with a parser and a callback that share the same route type."
          :code $ quote $ defn listen-address! (rules parse-route notify! router-mode)
            assert (str "|invalid router-demo: " router-mode)
              includes? (#{} :history :hash) router-mode
            match router-mode
              :hash $ js/window.addEventListener |hashchange $ fn (event)
                let
                    path-info $ parse-route
                      strip-sharp $ js-ffi.contract/expect-string |location.hash js/location.hash
                      , rules
                  if (not @*ignored?)
                    do
                      js/setTimeout
                        fn () $ notify! path-info
                        , 0
                      , &unit
                    , &unit
              :history $ js/window.addEventListener |popstate $ fn (event)
                let
                    current-address $ str js/location.pathname js/location.search
                  notify! $ parse-route current-address rules
              _ $ js/console.warn "|unknown mode:" router-mode
            , &unit
          :schema $ quote $ Fn (List respo-router.schema/RouteRule)
            Fn String (List respo-router.schema/RouteRule) (-> Route)
            Fn Route (-> Unit) (:features :io :js-ffi :state)
            , Tag (-> Unit) (:generics Route) (:features :io :js-ffi :state)
        'listen-typed! $ %{} 'CodeEntry
          :doc "|Listen for browser navigation with a ParsedRouter callback."
          :code $ quote $ defn listen-typed! (rules notify! router-mode) (listen-address! rules parse-address-typed notify! router-mode)
          :schema $ quote $ Fn (List respo-router.schema/RouteRule)
            Fn respo-router.schema/ParsedRouter $ -> Unit
            , Tag (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.listener $ :require
          respo-router.parser :refer $ parse-address parse-address-typed
          respo-router.format :refer $ strip-sharp
    'respo-router.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store (initial-store)
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op) (js/console.log |dispatch! op)
            let
                store @*store
                new-store $ match op
                  (:states cursor s)
                    schema/Store :router (:router store) :states $ update-state-tree-any (:states store) cursor s
                  (:router/route router)
                    schema/Store :router router :states $ :states store
              reset! *store new-store
              render-app!
              render-router!
              , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'initial-store $ %{} 'CodeEntry
          :code $ quote $ defn initial-store ()
            let
                current-hash $ js-ffi.contract/expect-string |location.hash js/window.location.hash
                router $ parse-address (strip-sharp current-hash) router-rules
              schema/Store :router router :states $ :states schema/store
          :schema $ quote $ Fn (-> schema/Store) (:features :js-ffi)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (calcit.js/load-console-formatter!) (render-app!) (listen! router-rules dispatch! router-mode) (render-router!) (println "|app started!") &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target () (respo.ffi.browser/query-selector |.app)
          :schema $ quote $ Fn
            -> $ Option respo.dom/DomElement
            :features :js-ffi
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!) (render-app!)
                (js-cast hud! (Fn String String (-> Unit)))
                  , |ok~ |Ok
              (js-cast hud! (Fn String JsObject (-> Unit)))
                , |error build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! () (; println |render-app: @*store)
            match (mount-target)
              (:some target)
                render! target (comp-container @*store) dispatch!
              (:none) (raise |[Respo/render!]-expected-mount-target)
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-router! $ %{} 'CodeEntry
          :code $ quote $ defn render-router! ()
            render-url! (:router @*store) router-rules router-mode
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'router-mode $ %{} 'CodeEntry
          :code $ quote $ def router-mode :hash
          :schema $ quote Tag
        'update-state-tree-any $ %{} 'CodeEntry
          :code $ quote $ defn update-state-tree-any (states cursor new-state)
            if (empty? cursor)
              assoc states (any:box :data) new-state
              let
                  key $ any:box $ &list:nth cursor 0
                  branch $ match (get states key)
                    (:some branch-any)
                      match
                        any:downcast branch-any $ Map Any Any
                        (:some branch-map) branch-map
                        (:none) ({})
                    (:none) ({})
                assoc states key $ any:box $ update-state-tree-any branch (&list:rest cursor) new-state
          :schema $ quote $ Fn (Map Any Any) (List respo.schema/CoordKey) Any
            -> $ Map Any Any
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.main $ :require
          respo.core :refer $ render! clear-cache!
          respo.cursor :refer $ update-states
          respo-router.comp.container :refer $ comp-container
          respo-router.listener :refer $ listen!
          respo-router.parser :refer $ parse-address
          respo-router.format :refer $ strip-sharp
          respo-router.schema :as schema
          respo-router.core :refer $ render-url!
          respo-router.schema :refer $ router-rules
          respo-router.config :refer $ dev?
          |bottom-tip :default hud!
          |./calcit.build-errors :default build-errors
    'respo-router.parser $ %{} 'FileEntry
      :defs $ {}
        'extract-address $ %{} 'CodeEntry
          :code $ quote $ defn extract-address (address)
            let
                query-index $ .find-index address |?
                text-path $ match query-index
                  (:some index)
                    .slice address 0 $ Some index
                  (:none) address
                query $ match query-index
                  (:some index)
                    parse-query $ .slice address (inc index) None
                  (:none) ({})
                segments $ filter (split text-path |/)
                  fn (piece)
                    not $ &= | $ trim piece
              respo-router.schema/Address :segments segments :query query
          :schema $ quote $ Fn String (-> respo-router.schema/Address)
        'list-to-tuple $ %{} 'CodeEntry
          :code $ quote $ defn list-to-tuple (r-tag ret)
            match (.len ret)
              0 $ respo-router.schema/RouteTuple :0 r-tag
              1 $ respo-router.schema/RouteTuple :1 r-tag $ &list:nth ret 0
              2 $ respo-router.schema/RouteTuple :2 r-tag (&list:nth ret 0) (&list:nth ret 1)
              3 $ respo-router.schema/RouteTuple :3 r-tag (&list:nth ret 0) (&list:nth ret 1) (&list:nth ret 2)
              4 $ respo-router.schema/RouteTuple :4 r-tag (&list:nth ret 0) (&list:nth ret 1) (&list:nth ret 2) (&list:nth ret 3)
              5 $ respo-router.schema/RouteTuple :5 r-tag (&list:nth ret 0) (&list:nth ret 1) (&list:nth ret 2) (&list:nth ret 3) (&list:nth ret 4)
              _ $ raise "|too many parameters"
          :schema $ quote $ Fn Tag (List String) (-> respo-router.schema/RouteTuple)
        'match-pattern $ %{} 'CodeEntry
          :code $ quote $ defn match-pattern (acc paths pattern)
            match (destruct-list pattern)
              (:none) (Some acc)
              (:some p0 ps)
                match p0
                  (String text)
                    if
                      and
                        not $ empty? paths
                        &= (&list:nth paths 0) text
                      recur acc (rest paths) ps
                      , None
                  (Symbol _param)
                    recur
                      conj acc $ &list:nth paths 0
                      rest paths
                      , ps
                  (Tag _param)
                    recur
                      conj acc $ &list:nth paths 0
                      rest paths
                      , ps
          :schema $ quote $ Fn (List String) (List String) (List respo-router.schema/RouteSegment)
            -> $ Option $ List String
        'match-route $ %{} 'CodeEntry
          :code $ quote $ defn match-route (paths rules)
            match (destruct-list rules)
              (:none) (respo-router.schema/RouteMatch :miss paths)
              (:some r0 rs)
                let
                    r-tag $ :name r0
                    pattern $ :pattern r0
                  if
                    or (empty? pattern)
                      < (.len paths) (.len pattern)
                    recur paths rs
                    let
                        ret $ match-pattern ([]) paths pattern
                      match ret
                        (:none) (recur paths rs)
                        (:some params)
                          respo-router.schema/RouteMatch :hit
                            respo-router.schema/RouteEntry :name r-tag :params params :pattern $ Some pattern
                            slice paths $ .len pattern
          :schema $ quote $ Fn (List String) (List respo-router.schema/RouteRule) (-> respo-router.schema/RouteMatch)
          :tests $ [] $ %{} 'TestEntry (:name |returns-typed-hit-and-remaining-path)
            :code $ quote $ let
                rules $ [] $ respo-router.schema/RouteRule :name :team :pattern ([] |team :id |room :room-id)
                entry $ respo-router.schema/RouteEntry :name :team :params ([] |abc |blue) :pattern $ Some
                  :pattern $ &list:nth rules 0
              assert=
                respo-router.schema/RouteMatch :hit entry $ [] |rest
                match-route ([] |team |abc |room |blue |rest) rules
            :tags $ #{} :regression :router
        'parse-address $ %{} 'CodeEntry
          :code $ quote $ defn parse-address (address rules)
            let
                parts $ extract-address $ slash-trim-left address
                path $ parse-route-steps ([]) (:segments parts) rules
                query $ :query parts
              respo-router.schema/Router :path path :query query
          :schema $ quote $ Fn String (List respo-router.schema/RouteRule) (-> respo-router.schema/Router)
          :tests $ []
            %{} 'TestEntry (:name |parses-empty-path)
              :code $ quote $ assert |Expected-equal-values:
                &=
                  respo-router.schema/Router :path ([]) :query $ {}
                  parse-address |/ $ []
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |parses-nested-path)
              :code $ quote $ let
                  rule-a $ respo-router.schema/RouteRule :name :a :pattern $ [] |a
                  rule-b $ respo-router.schema/RouteRule :name :b :pattern $ [] |b
                  step-a $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :a :params ([]) :pattern
                    Some $ :pattern rule-a
                  step-b $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :b :params ([]) :pattern
                    Some $ :pattern rule-b
                assert |Expected-equal-values: $ &=
                  respo-router.schema/Router :path ([] step-a step-b step-a step-a) :query $ {}
                  parse-address |/a/b/a/a $ [] rule-a rule-b
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |parses-path-parameters)
              :code $ quote $ let
                  rule-a $ respo-router.schema/RouteRule :name :a :pattern $ [] |a |b |c
                  step-a $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :a :params ([]) :pattern
                    Some $ :pattern rule-a
                assert |Expected-equal-values: $ &=
                  respo-router.schema/Router :path ([] step-a) :query $ {}
                  parse-address |/a/b/c $ [] rule-a
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |parses-tag-parameter)
              :code $ quote $ let
                  rule-c $ respo-router.schema/RouteRule :name :component :pattern $ [] |component :name
                  step-c $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :component :params ([] |button) :pattern
                    Some $ :pattern rule-c
                assert=
                  respo-router.schema/Router :path ([] step-c) :query $ {}
                  parse-address |/component/button $ [] rule-c
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |parses-404-path)
              :code $ quote $ assert |Expected-equal-values:
                &=
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :unmatched $ [] |ddd
                    , :query $ {}
                  parse-address |/ddd $ [] $ respo-router.schema/RouteRule :name :a :pattern ([] |a |b |c)
              :tags $ #{} :router :unit
            %{} 'TestEntry (:name |preserves-partial-match-404)
              :code $ quote $ let
                  rule-t $ respo-router.schema/RouteRule :name :team :pattern $ [] |team 'team-id
                  step-t $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :team :params ([] |t123) :pattern
                    Some $ :pattern rule-t
                assert=
                  respo-router.schema/Router :path
                    [] step-t $ respo-router.schema/RouteStep :unmatched $ [] |unknown
                    , :query $ {}
                  parse-address |/team/t123/unknown $ [] rule-t
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |skips-empty-pattern)
              :code $ quote $ let
                  rule-home $ respo-router.schema/RouteRule :name :home :pattern $ []
                  rule-a $ respo-router.schema/RouteRule :name :a :pattern $ [] |a
                  step-a $ respo-router.schema/RouteStep :matched $ respo-router.schema/RouteEntry :name :a :params ([]) :pattern
                    Some $ :pattern rule-a
                assert=
                  respo-router.schema/Router :path ([] step-a) :query $ {}
                  parse-address |/a $ [] rule-home rule-a
                assert=
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :unmatched $ [] |x
                    , :query $ {}
                  parse-address |/x $ [] rule-home
                assert=
                  respo-router.schema/Router :path ([]) :query $ {}
                  parse-address |/ $ [] rule-home
              :tags $ #{} :regression :router
            %{} 'TestEntry (:name |parses-query-string)
              :code $ quote $ do
                assert=
                  respo-router.schema/Router :path ([]) :query $ {} $ |q |hello
                  parse-address |/?q=hello $ []
                assert=
                  respo-router.schema/Router :path ([]) :query $ {}
                  parse-address |/? $ []
                assert=
                  respo-router.schema/Router :path
                    [] $ respo-router.schema/RouteStep :unmatched $ [] "|中文😀"
                    , :query $ {} $ |q |hello?world
                  parse-address "|/中文😀?q=hello?world" $ []
              :tags $ #{} :router :unit
        'parse-address-typed $ %{} 'CodeEntry
          :doc "|Parse an address into typed route steps with String query values."
          :code $ quote $ defn parse-address-typed (address rules)
            let
                parts $ extract-address $ slash-trim-left address
              respo-router.schema/ParsedRouter :path
                parse-route-steps ([]) (:segments parts) rules
                , :query $ :query parts
          :schema $ quote $ Fn String (List respo-router.schema/RouteRule) (-> respo-router.schema/ParsedRouter)
          :tests $ [] $ %{} 'TestEntry (:name |typed-path-preserves-hit-miss-and-query)
            :code $ quote $ let
                rules $ [] $ respo-router.schema/RouteRule :name :team :pattern ([] |team :id)
                entry $ respo-router.schema/RouteEntry :name :team :params ([] |abc) :pattern $ Some
                  :pattern $ &list:nth rules 0
              assert=
                respo-router.schema/ParsedRouter :path
                  [] (respo-router.schema/RouteStep :matched entry)
                    respo-router.schema/RouteStep :unmatched $ [] |tail
                  , :query $ {} $ |q |1
                parse-address-typed |/team/abc/tail?q=1 rules
            :tags $ #{} :regression :router
        'parse-path $ %{} 'CodeEntry
          :code $ quote $ defn parse-path (acc paths rules)
            .concat acc $ map
              parse-route-steps ([]) paths rules
              fn (step)
                match step
                  (:matched entry)
                    list-to-tuple (:name entry) (:params entry)
                  (:unmatched remaining) (respo-router.schema/RouteTuple :404 remaining)
          :schema $ quote $ Fn (List respo-router.schema/RouteTuple) (List String) (List respo-router.schema/RouteRule)
            -> $ List respo-router.schema/RouteTuple
        'parse-query $ %{} 'CodeEntry
          :code $ quote $ defn parse-query (text)
            if
              &= | $ trim text
              {}
              let
                  init $ assert-type ({}) (Map String String)
                foldl (split text |&) init $ fn (acc piece)
                  let
                      parts $ split piece |=
                      k $ .unwrap-or (nth parts 0) |
                      v $ .unwrap-or (nth parts 1) |
                    .assoc acc k v
          :schema $ quote $ Fn String
            -> $ Map String String
        'parse-route-steps $ %{} 'CodeEntry
          :doc "|Accumulate matched route entries and the unmatched path tail."
          :code $ quote $ defn parse-route-steps (acc paths rules)
            if (empty? paths) acc $ match (match-route paths rules)
              (:hit entry remaining)
                recur
                  append acc $ respo-router.schema/RouteStep :matched entry
                  , remaining rules
              (:miss remaining)
                append acc $ respo-router.schema/RouteStep :unmatched remaining
          :schema $ quote $ Fn (List respo-router.schema/RouteStep) (List String) (List respo-router.schema/RouteRule)
            -> $ List respo-router.schema/RouteStep
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.parser $ :require
          respo-router.format :refer $ slash-trim-left
    'respo-router.schema $ %{} 'FileEntry
      :defs $ {}
        'Address $ %{} 'CodeEntry
          :doc "|An address split into its non-empty path segments and its parsed query."
          :code $ quote $ defstruct Address
            :segments $ List String
            :query $ Map String String
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :doc "|Dispatch Op of the demo app, bound to the :dispatch-op type slot. Apps using router handlers need a `:router/route respo-router.schema/Router` variant in their own Op."
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) Any
            :router/route respo-router.schema/Router
          :schema $ quote EnumDef
        'ParsedRouter $ %{} 'CodeEntry
          :doc "|A parsed address with a typed path. Query values from URLs are always Strings."
          :code $ quote $ defstruct ParsedRouter
            :path $ List respo-router.schema/RouteStep
            :query $ Map String String
          :schema $ quote StructDef
        'QueryValue $ %{} 'CodeEntry
          :doc "|A query value: a String, or a Number when an app builds a router by hand. Parsed queries are always Strings."
          :code $ quote $ defunion QueryValue String Number
          :schema $ quote UnionDef
        'RouteEntry $ %{} 'CodeEntry
          :doc "|A matched route name and its ordered String parameters before tuple encoding."
          :code $ quote $ defstruct RouteEntry (:name Tag)
            :params $ List String
            :pattern $ Option $ List respo-router.schema/RouteSegment
          :schema $ quote StructDef
        'RouteMatch $ %{} 'CodeEntry
          :doc "|Result of matching the head of a path: `:hit` carries the route entry and the remaining segments, `:miss` carries the segments no rule matched."
          :code $ quote $ defenum RouteMatch
            :hit respo-router.schema/RouteEntry $ List String
            :miss $ List String
          :schema $ quote EnumDef
        'RouteRule $ %{} 'CodeEntry
          :doc "|A checked router rule: the route name and its pattern. Apps write rules as `RouteRule :name :team :pattern $ [] |team 'team-id`; the pattern literal is checked as `List RouteSegment`."
          :code $ quote $ defstruct RouteRule (:name Tag)
            :pattern $ List respo-router.schema/RouteSegment
          :schema $ quote StructDef
        'RouteSegment $ %{} 'CodeEntry
          :doc "|One segment of a route pattern: a String is a literal path segment, a Symbol or a Tag names a parameter, e.g. `[] |team 'team-id` or `[] |team :team-id`."
          :code $ quote $ defunion RouteSegment String Symbol Tag
          :schema $ quote UnionDef
        'RouteStep $ %{} 'CodeEntry
          :doc "|A matched route entry or the path tail for which no rule matched."
          :code $ quote $ defenum RouteStep (:matched respo-router.schema/RouteEntry)
            :unmatched $ List String
          :schema $ quote EnumDef
        'RouteTuple $ %{} 'CodeEntry
          :doc "|Nominal route tuple representing a matched route tag with 0..5 String parameters or a :404 unmatched path tail."
          :code $ quote $ defenum RouteTuple (:0 Tag) (:1 Tag String) (:2 Tag String String) (:3 Tag String String String) (:4 Tag String String String String) (:5 Tag String String String String String)
            :404 $ List String
          :schema $ quote EnumDef
        'Router $ %{} 'CodeEntry
          :doc "|Router state. `:path` holds the matched entries, such as `:: :team |t1` (route name plus String parameters) or `:: :404 ([] |a |b)` for the unmatched rest; `:query` maps names to QueryValue."
          :code $ quote $ defstruct Router
            :path $ List respo-router.schema/RouteStep
            :query $ Map String respo-router.schema/QueryValue
          :schema $ quote StructDef
        'Store $ %{} 'CodeEntry
          :doc "|Store of the demo app: the router state and Respo's component states."
          :code $ quote $ defstruct Store (:router respo-router.schema/Router)
            :states $ Map Any Any
          :schema $ quote StructDef
        'path-segments $ %{} 'CodeEntry
          :code $ quote $ defn path-segments (value)
            match
              try-decode-map-as value $ List String
              (:ok items) items
              (:err _)
                match
                  try-decode-map-as value $ List Dynamic
                  (:ok _)
                    raise "|[respo-router/path-segments] expected String segment"
                  (:err _) (raise "|[respo-router/path-segments] expected List")
          :schema $ quote $ Fn Input
            -> $ List String
            :generics Input
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |valid-empty)
              :code $ quote $ assert= ([])
                path-segments $ []
              :tags $ #{} :boundary :router
            %{} 'TestEntry (:name |valid-unicode)
              :code $ quote $ assert= ([] |team "|中文😀")
                path-segments $ [] |team "|中文😀"
              :tags $ #{} :boundary :router
            %{} 'TestEntry (:expect-trap "|[respo-router/path-segments] expected List") (:name |reject-non-list)
              :code $ quote $ path-segments |team
              :tags $ #{} :boundary :router :trap
            %{} 'TestEntry
              :expect-trap "|[respo-router/path-segments] expected String segment"
              :name |reject-invalid-element
              :code $ quote $ path-segments ([] |team 1)
              :tags $ #{} :boundary :router :trap
        'read-item $ %{} 'CodeEntry
          :code $ quote $ defn read-item (values index decode)
            let
                items $ match values
                  (:0 tag)
                    [] $ assert-type tag Dynamic
                  (:1 tag a)
                    [] (assert-type tag Dynamic) (assert-type a Dynamic)
                  (:2 tag a b)
                    [] (assert-type tag Dynamic) (assert-type a Dynamic) (assert-type b Dynamic)
                  (:3 tag a b c)
                    [] (assert-type tag Dynamic) (assert-type a Dynamic) (assert-type b Dynamic) (assert-type c Dynamic)
                  (:4 tag a b c d)
                    [] (assert-type tag Dynamic) (assert-type a Dynamic) (assert-type b Dynamic) (assert-type c Dynamic) (assert-type d Dynamic)
                  (:5 tag a b c d e)
                    [] (assert-type tag Dynamic) (assert-type a Dynamic) (assert-type b Dynamic) (assert-type c Dynamic) (assert-type d Dynamic) (assert-type e Dynamic)
                  (:404 rem)
                    [] (assert-type :404 Dynamic) (assert-type rem Dynamic)
              if
                and (>= index 0)
                  < index $ &list:count items
                decode $ &list:nth items index
                raise $ str-spaced |Missing |item |at |index index |in: values
          :schema $ quote $ Fn RouteTuple Number
            Fn Dynamic $ -> Output
            -> Output
            :generics Output
            :open :decode
        'router $ %{} 'CodeEntry
          :code $ quote $ def router
            Router :path ([]) :query $ {}
          :schema $ quote Router
        'router-rules $ %{} 'CodeEntry
          :code $ quote $ def router-rules
            []
              RouteRule :name :team :pattern $ [] |team 'team-id
              RouteRule :name :room :pattern $ [] |room 'room-id
              RouteRule :name :search :pattern $ [] |search
          :schema $ quote $ List RouteRule
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :router router :states $ {}
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns respo-router.schema

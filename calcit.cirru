
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {}
    :client $ {} (:init-fn 'app.client/main!) (:reload-fn 'app.client/reload!) (:target :browser)
      :feature-policy $ {} (:io :warn) (:state :warn)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/DispatchOp
    :default $ {} (:init-fn 'app.server/main!) (:reload-fn 'app.server/reload!) (:target :node)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/DispatchOp
  :files $ {}
    'app.bookmark $ %{} 'FileEntry
      :defs $ {}
        '%bookmark $ %{} 'CodeEntry
          :code $ quote $ defenum %bookmark (:impls BookmarkTrait)
            :def String String $ List String
            :ns String $ List String
          :schema $ quote EnumDef
        'Bookmark $ %{} 'CodeEntry
          :doc "|Normalize an already local %bookmark value. Construct new local values with `app.bookmark/%bookmark :def ns-text def-text focus` or the :ns variant. Serialized or anonymous input requires checked boundary conversion before this nominal API."
          :code $ quote $ defn Bookmark (b)
            match b
              (:def ns' def' f) (%bookmark :def ns' def' f)
              (:ns ns' f) (%bookmark :ns ns' f)
          :schema $ quote $ Fn app.bookmark/%bookmark (-> app.bookmark/%bookmark)
        'BookmarkImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl %bookmark BookmarkTrait
            .get-focus $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> (List String)
              match self
                (:def ns' def' f) f
                (:ns ns' f) f
            .get-ns $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> String
              match self
                (:def ns' def' f) ns'
                (:ns ns' f) ns'
            .is-ns? $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> Bool
              match self
                (:def _ns _def _f) false
                (:ns _ns _f) true
            .is-def? $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> Bool
              match self
                (:def _ns _def _f) true
                (:ns _ns _f) false
            .update-focus $ fn (self updater)
              fn-type $ Fn app.bookmark/%bookmark
                Fn (List String)
                  -> $ List String
                -> app.bookmark/%bookmark
              match self
                (:def ns' def' f)
                  %bookmark :def ns' def' $ updater f
                (:ns ns' f)
                  %bookmark :ns ns' $ updater f
            .to-path $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> (List PathSegment)
              match self
                (:def ns' def' f)
                  ->
                    mapcat f $ fn (x)
                      fn-type $ Fn String $ -> (List PathSegment)
                      [] :data x
                    prepend :code
                    prepend def'
                    prepend :defs
                    prepend ns'
                    prepend :files
                (:ns ns' f)
                  ->
                    mapcat f $ fn (x)
                      fn-type $ Fn String $ -> (List PathSegment)
                      [] :data x
                    prepend :code
                    prepend :ns
                    prepend ns'
                    prepend :files
            .preview $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> String
              match self
                (:def ns' def' f) (str ns' |/ def')
                (:ns ns' f) (str ns' |/)
            .get-parent $ fn (self)
              fn-type $ Fn app.bookmark/%bookmark $ -> (Option app.bookmark/%bookmark)
              match self
                (:def ns' def' f)
                  if (empty? f) None $ Some $ %bookmark :def ns' def' (butlast f)
                (:ns ns' f)
                  if (empty? f) None $ Some $ %bookmark :ns ns' (butlast f)
          :schema $ quote Impl
        'BookmarkTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait BookmarkTrait
            .get-focus $ Fn app.bookmark/%bookmark $ -> (List String)
            .get-ns $ Fn app.bookmark/%bookmark $ -> String
            .is-ns? $ Fn app.bookmark/%bookmark $ -> Bool
            .is-def? $ Fn app.bookmark/%bookmark $ -> Bool
            .update-focus $ Fn app.bookmark/%bookmark
              Fn (List String)
                -> $ List String
              -> app.bookmark/%bookmark
            .to-path $ Fn app.bookmark/%bookmark $ -> (List app.bookmark/PathSegment)
            .preview $ Fn app.bookmark/%bookmark $ -> String
            .get-parent $ Fn app.bookmark/%bookmark $ -> (Option app.bookmark/%bookmark)
          :schema $ quote Trait
        'PathSegment $ %{} 'CodeEntry
          :code $ quote $ defunion PathSegment Tag String
          :schema $ quote UnionDef
        'get-focus $ %{} 'CodeEntry
          :code $ quote $ defn get-focus (bookmark) (.get-focus bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark
            -> $ List String
        'get-namespace $ %{} 'CodeEntry
          :code $ quote $ defn get-namespace (bookmark) (.get-ns bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark (-> String)
        'get-parent $ %{} 'CodeEntry
          :code $ quote $ defn get-parent (bookmark) (.get-parent bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark
            -> $ Option app.bookmark/%bookmark
        'preview $ %{} 'CodeEntry
          :code $ quote $ defn preview (bookmark) (.preview bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark (-> String)
        'read-bookmark $ %{} 'CodeEntry
          :doc "|Checked wire recovery: treat incoming enum names/origins as data, check exact ns/def payload arity plus String fields and String focus paths, then construct the local %bookmark. This restores local methods without trusting serialized nominal identity."
          :code $ quote $ defn read-bookmark (raw) (decode-map-as raw app.bookmark/%bookmark)
          :schema $ quote $ Fn Input (-> app.bookmark/%bookmark) (:generics Input)
        'read-bookmarks $ %{} 'CodeEntry
          :doc "|Check the incoming list once and recover each bookmark through read-bookmark; keep the existing wire shape while returning a closed local bookmark list."
          :code $ quote $ defn read-bookmarks (raw)
            decode-map-as raw $ List app.bookmark/%bookmark
          :schema $ quote $ Fn Input
            -> $ List app.bookmark/%bookmark
            :generics Input
          :tests $ [] $ %{} 'TestEntry (:name |wire-recovery-keeps-local-bookmarks)
            :code $ quote $ let
                original $ []
                  %bookmark :ns |demo.main $ []
                  %bookmark :def |demo.main |keep $ [] |b "|中文"
                restored $ read-bookmarks $ .unwrap
                  try-parse-cirru-edn-as (format-cirru-edn original) app.schema/WireValue
              assert= original restored
              assert= ([] |b "|中文")
                get-focus $ .unwrap $ last restored
            :tags $ #{} :unit
        'read-optional-bookmark $ %{} 'CodeEntry
          :code $ quote $ defn read-optional-bookmark (raw)
            decode-map-as raw $ Option app.bookmark/%bookmark
          :schema $ quote $ Fn Input
            -> $ Option app.bookmark/%bookmark
            :generics Input
        'to-path $ %{} 'CodeEntry
          :code $ quote $ defn to-path (bookmark) (.to-path bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark
            -> $ List PathSegment
          :tests $ [] $ %{} 'TestEntry (:name |typed-paths-focus-and-parent)
            :code $ quote $ let
                root $ %bookmark :ns |demo.main $ []
                nested $ %bookmark :def |demo.main |keep $ [] |a |b
              assert= ([] :files |demo.main :ns :code) (to-path root)
              assert=
                [] :files |demo.main :defs |keep :code :data |a :data |b
                to-path nested
              assert= None $ get-parent root
              assert= |demo.main $ .get-ns nested
              assert= true $ .is-ns? root
              assert= true $ .is-def? nested
              assert= |demo.main/keep $ preview nested
              match (get-parent nested)
                (:some parent)
                  do
                    assert= ([] |a) (get-focus parent)
                    assert= |demo.main/keep $ preview parent
                (:none) (raise |Expected-parent-bookmark)
              assert= ([] |a |b |c)
                get-focus $ update-focus nested $ fn (focus)
                  fn-type $ Fn (List String)
                    -> $ List String
                  conj focus |c
            :tags $ #{} :unit
        'update-focus $ %{} 'CodeEntry
          :code $ quote $ defn update-focus (bookmark updater) (.update-focus bookmark updater)
          :schema $ quote $ Fn app.bookmark/%bookmark
            Fn (List String)
              -> $ List String
            -> app.bookmark/%bookmark
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.bookmark $ :require (app.schema :as app-schema)
    'app.client $ %{} 'FileEntry
      :defs $ {}
        '*connecting? $ %{} 'CodeEntry
          :code $ quote $ defref *connecting? false
          :schema $ quote $ Ref Bool
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store None
          :schema $ quote $ Ref
            Option $ Map Tag schema/WireValue
        'connect! $ %{} 'CodeEntry
          :code $ quote $ defn connect! () (js/console.info |Connecting...) (reset! *connecting? true)
            let
                opened $ fn (event)
                  fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                  simulate-login!
                  detect-watching!
                  heartbeat!
                  , &unit
                closed $ fn (event)
                  fn-type $ Fn js-ffi.browser/EventHost (-> Unit) (:features :io :js-ffi :state)
                  let
                      prev @*store
                    reset! *store None
                    reset! *connecting? false
                    js/console.error "|Lost connection!"
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states/clear
                    on-store-change! None prev
                    , &unit
                received $ fn (data)
                  fn-type $ Fn EdnValue (-> Unit) (:features :io :js-ffi :state)
                  match data
                    (:list items)
                      if
                        &>= (count items) 2
                        match (get items 0)
                          (:some first-item)
                            match first-item
                              (:tag tag-name)
                                if (= tag-name |snapshot)
                                  match (get items 1)
                                    (:some second-item)
                                      match second-item
                                        (:string payload)
                                          match
                                            try-parse-cirru-edn-as payload $ Map Tag app.schema/WireValue
                                            (:ok next-store)
                                              let
                                                  prev @*store
                                                reset! *store $ Some next-store
                                                on-store-change! (Some next-store) prev
                                                , &unit
                                            (:err err)
                                              do (eprintln |Failed-to-decode-snapshot: err) &unit
                                        _ $ do (eprintln "|Expected snapshot payload string") &unit
                                    (:none)
                                      do (eprintln "|Unknown op:" data) &unit
                                  do (eprintln "|Unknown op tag:" tag-name) &unit
                              _ $ do (eprintln "|Unknown op:" data) &unit
                          (:none)
                            do (eprintln "|Unknown op:" data) &unit
                        do (eprintln "|Unknown op:" data) &unit
                    _ $ do (eprintln "|Unknown op:" data) &unit
              ws-edn.client/ws-connect-typed! (ws-host)
                ws-edn.client/ClientConfig :retry-base-ms None :retry-max-ms None :retry-jitter None :heartbeat-timeout-ms None :class-mapper $ assert-type ({}) (Map Tag Any)
                ws-edn.client/ClientCallbacks :on-open (Some opened) :on-close (Some closed) :on-error None :on-data $ Some received
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state) (:open :decode)
        'detect-watching! $ %{} 'CodeEntry
          :code $ quote $ defn detect-watching! ()
            match
              get (parse-query!) |watching
              (:none) &unit
              (:some raw)
                dispatch! $ app.updater.router/route-op $ app.updater.router/Route :watching (decode-map-as raw String)
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when
              and config/dev? $ not=
                decode-map-as (&enum:nth op 0) Tag
                , :states
              js/console.info |Dispatch op
            match (updater/read-ui-state-op op)
              (:some action)
                do (updater/dispatch-ui! action) (render-app!)
              (:none)
                do
                  when
                    contains? (#{} :effect/save-files :ir/indent :ir/unindent :ir/reset-files)
                      decode-map-as (&enum:nth op 0) Tag
                    reset! updater/*states $ updater/clear-editor @updater/*states
                    render-app!
                  send-op! op
            , &unit
          :schema $ quote $ Fn schema/DispatchOp (-> Unit) (:features :io :js-ffi :state) (:open :decode)
        'editor-route? $ %{} 'CodeEntry
          :code $ quote $ defn editor-route? (router)
            match (try-decode-map-as router schema/RouterPayload)
              (:ok payload)
                match payload
                  (:editor _data) true
                  _ false
              (:err _e)
                match (try-decode-map-as router schema/RouterView)
                  (:ok view)
                    match view
                      (:editor) true
                      _ false
                  (:err _e2) false
          :schema $ quote $ Fn Raw (-> Bool) (:generics Raw)
          :tests $ [] $ %{} 'TestEntry (:name |router-view-and-payload)
            :code $ quote $ do
              assert= true $ editor-route? $ schema/RouterView :editor
              assert= true $ editor-route? $ schema/RouterPayload :editor |data
              assert= false $ editor-route? $ schema/RouterView :files
              assert= false $ editor-route? :invalid
            :tags $ #{} :unit
        'heartbeat! $ %{} 'CodeEntry
          :code $ quote $ defn heartbeat! ()
            js/setTimeout
              fn ()
                fn-type $ Fn (-> Unit) (:features :io :js-ffi :state)
                when (ws-connected?)
                  send-op! $ schema/DispatchOp :ping
                heartbeat!
                , &unit
              , 20000
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            when config/dev? $ calcit.js/load-console-formatter!
            println "|Running mode:" $ if config/dev? |dev |release
            render-app!
            connect!
            js/window.addEventListener |keydown $ fn (event)
              fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              match @*store
                (:some store)
                  when
                    .some? $ get store :router
                    on-window-keydown (js-ffi.browser/keyboard-event-host event) dispatch!
                (:none) &unit
              , &unit
            js/window.addEventListener |focus $ fn (_event)
              fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              retry-connect!
              , &unit
            js/window.addEventListener |visibilitychange $ fn (_event)
              fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
              match (js-ffi.browser/visibility-state)
                (:visible)
                  do (retry-connect!) &unit
                _ &unit
            println "|App started!"
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            .query-selector (js-cast js/document 'respo.dom/DomDocument) |.app
          :schema $ quote $ Fn
            -> $ JsNullish respo.dom/DomElement
            :features :js-ffi
        'on-store-change! $ %{} 'CodeEntry
          :code $ quote $ defn on-store-change! (store _previous) (render-app!)
            match store
              (:some fields)
                match (get fields :router)
                  (:some router)
                    when (editor-route? router) (focus!)
                  (:none) &unit
              (:none) &unit
            , &unit
          :schema $ quote $ Fn
            Option $ Map Tag schema/WireValue
            Option $ Map Tag schema/WireValue
            -> Unit
            :features :io :js-ffi :state
            :open :decode
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            let
                show-tip! $ js-cast tip! $ Fn String String (-> Unit)
              if
                .none? $ app.schema/optional-legacy-value build-errors
                do (clear-cache!) (render-app!) (println "|Code updated.") (show-tip! |ok~ |)
                show-tip! |error $ str build-errors
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            respo.core/render-with! (mount-target)
              fn ()
                fn-type $ Fn $ -> respo.schema/Component
                comp-container @updater/*states @*store
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'retry-connect! $ %{} 'CodeEntry
          :code $ quote $ defn retry-connect! ()
            if
              and (.none? @*store) (not @*connecting?)
              connect!
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'send-op! $ %{} 'CodeEntry
          :code $ quote $ defn send-op! (op) (ws-send! op)
          :schema $ quote $ Fn schema/DispatchOp (-> Unit) (:features :js-ffi :state)
        'simulate-login! $ %{} 'CodeEntry
          :code $ quote $ defn simulate-login! ()
            let
                key $ :storage-key config/site
              match (js-ffi.browser/storage-get key)
                (:some raw)
                  match
                    try-parse-cirru-edn-as raw $ List String
                    (:ok creds)
                      dispatch! $ schema/DispatchOp :user/log-in creds
                    (:err _err) (println "|Invalid login storage.")
                (:none) (println "|Found no storage.")
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc "|browser side main file")
        :code $ quote $ ns app.client
          :require
            respo.core :refer $ render! clear-cache! *changes-logger
            app.comp.container :refer $ comp-container
            app.client-util :refer $ ws-host parse-query!
            app.util.dom :refer $ focus!
            app.util.shortcuts :refer $ on-window-keydown
            app.client-updater :as updater
            ws-edn.client :refer $ ws-connect! ws-send! ws-connected?
            app.config :as config
            |bottom-tip :default tip!
            |./calcit.build-errors :default build-errors
            app.schema :as schema
    'app.client-updater $ %{} 'FileEntry
      :defs $ {}
        '*states $ %{} 'CodeEntry
          :code $ quote $ defref *states
            let
                inner $ assoc (app.util/empty-wire-map) :cursor $ assert-type ([]) (List app.schema/WireValue)
              assoc (app.util/empty-wire-map) :states inner
          :schema $ quote $ Ref (Map app.schema/WireValue app.schema/WireValue)
        'EventHandler $ %{} 'CodeEntry
          :doc "|Local Respo event handler type alias matching respo.calcit 0.20.9 deftype EventHandler while pinned to the warning-free respo.calcit 0.20.7 dependency graph."
          :code $ quote $ deftype EventHandler
            Fn respo.schema/RespoEvent
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :state
        'States $ %{} 'CodeEntry
          :doc "|Local Respo states tree type alias matching respo.calcit 0.20.9 deftype States while pinned to the warning-free respo.calcit 0.20.7 dependency graph."
          :code $ quote $ deftype States respo.schema/States
        'UiStateOp $ %{} 'CodeEntry
          :doc "|Local Respo state changes. Widget data stays open, while cursor keys and merge patch structure are checked."
          :code $ quote $ defenum UiStateOp
            :states (List respo.schema/CoordKey) app.schema/WireValue
            :states-merge (List respo.schema/CoordKey) app.schema/WireValue $ Map Tag app.schema/WireValue
            :states/clear
            :manual-state/abstract
            :manual-state/draft-box
          :schema $ quote EnumDef
        'abstract $ %{} 'CodeEntry
          :code $ quote $ defn abstract (states) (app.util/path-assoc-3 states :editor :data :abstract? true)
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
        'apply-ui-state $ %{} 'CodeEntry
          :code $ quote $ defn apply-ui-state (states op)
            match op
              (:states cursor value)
                let
                    wcursor $ map cursor $ fn (k)
                      fn-type $ Fn respo.schema/CoordKey $ -> app.schema/WireValue
                      match k
                        (Tag t) (assert-type t app.schema/WireValue)
                        (String s) (assert-type s app.schema/WireValue)
                        (Number n) (assert-type n app.schema/WireValue)
                  app.util/path-assoc-list states
                    conj wcursor $ assert-type :data app.schema/WireValue
                    , value
              (:states-merge cursor initial changes)
                let
                    wcursor $ map cursor $ fn (k)
                      fn-type $ Fn respo.schema/CoordKey $ -> app.schema/WireValue
                      match k
                        (Tag t) (assert-type t app.schema/WireValue)
                        (String s) (assert-type s app.schema/WireValue)
                        (Number n) (assert-type n app.schema/WireValue)
                    data-path $ conj wcursor $ assert-type :data app.schema/WireValue
                    base $ match (app.util/path-get-list states data-path)
                      (:some existing) (app.util/as-wire-map existing)
                      (:none) (app.util/as-wire-map initial)
                    wchanges $ decode-map-as changes $ Map app.schema/WireValue app.schema/WireValue
                    merged $ merge base wchanges
                  app.util/path-assoc-list states data-path merged
              (:states/clear)
                let
                    inner $ assoc (app.util/empty-wire-map) :cursor $ assert-type ([]) (List app.schema/WireValue)
                  assoc (app.util/empty-wire-map) :states inner
              (:manual-state/abstract) (abstract states)
              (:manual-state/draft-box) (draft-box states)
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) UiStateOp
            -> $ Map app.schema/WireValue app.schema/WireValue
            :features :io
        'clear-editor $ %{} 'CodeEntry
          :doc "|Clear per-bookmark String/Number state branches after checking the actual CoordKey map. Preserve Tag-scoped editor/plugin payloads, including false; absent editor scope is a no-op."
          :code $ quote $ defn clear-editor (states)
            match (get states :editor)
              (:none) states
              (:some raw-scope)
                let
                    scope $ decode-map-as raw-scope $ Map respo.schema/CoordKey app.schema/WireValue
                    kept $ filter-map-kv scope $ fn (key value)
                      fn-type $ Fn respo.schema/CoordKey app.schema/WireValue $ -> (MapEntryDecision app.schema/WireValue app.schema/WireValue)
                      match key
                        (Tag tag)
                          MapEntryDecision :keep (assert-type tag app.schema/WireValue) value
                        (String _name) (MapEntryDecision :drop)
                        (Number _index) (MapEntryDecision :drop)
                  assoc states :editor kept
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |mixed-key-editor-reset)
            :code $ quote $ do
              let
                  states $ {}
                    :editor $ {} (:data false)
                      :plugin $ {} $ :kept true
                      |demo.main/old $ {} $ :data |draft
                      2 $ {} $ :data |numeric
                    :other |kept
                assert=
                  {}
                    :editor $ {} (:data false)
                      :plugin $ {} $ :kept true
                    :other |kept
                  clear-editor states
              let
                  states $ {} $ :other |untouched
                assert= states $ clear-editor states
            :tags $ #{} :unit
        'dispatch-ui! $ %{} 'CodeEntry
          :doc "|Apply a typed local UI operation to the client state."
          :code $ quote $ defn dispatch-ui! (op) (swap! *states apply-ui-state op) &unit
          :schema $ quote $ Fn UiStateOp (-> Unit) (:features :io :state) (:open :decode)
        'draft-box $ %{} 'CodeEntry
          :code $ quote $ defn draft-box (states) (app.util/path-assoc-3 states :editor :data :draft-box? true)
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
        'read-ui-state-op $ %{} 'CodeEntry
          :doc "|Adapt the anonymous state events still emitted by Respo plugins."
          :code $ quote $ defn read-ui-state-op (op)
            match (try-decode-map-as op app.client-updater/UiStateOp)
              (:ok action) (Some action)
              (:err _e)
                match (try-decode-map-as op app.schema/DispatchOp)
                  (:ok dispatch-op)
                    match dispatch-op
                      (:states cursor value)
                        Some $ UiStateOp :states
                          decode-map-as cursor $ List respo.schema/CoordKey
                          , value
                      (:states-merge cursor initial changes)
                        Some $ UiStateOp :states-merge
                          decode-map-as cursor $ List respo.schema/CoordKey
                          , initial changes
                      (:states/clear)
                        Some $ UiStateOp :states/clear
                      (:manual-state/abstract)
                        Some $ UiStateOp :manual-state/abstract
                      (:manual-state/draft-box)
                        Some $ UiStateOp :manual-state/draft-box
                      _ None
                  (:err _e2)
                    match (try-decode-map-as op alerts-schema/Op)
                      (:ok alerts-op)
                        match alerts-op
                          (:states cursor payload)
                            Some $ UiStateOp :states cursor $ decode-map-as payload app.schema/WireValue
                          _ None
                      (:err _e3)
                        match (try-decode-map-as op message-schema/Op)
                          (:ok message-op)
                            match message-op
                              (:states cursor payload)
                                Some $ UiStateOp :states cursor $ decode-map-as payload app.schema/WireValue
                              _ None
                          (:err _e4) None
          :schema $ quote $ Fn Input
            -> $ Option UiStateOp
            :generics Input
          :tests $ []
            %{} 'TestEntry (:name |typed-state-and-legacy-plugin)
              :code $ quote $ let
                  cursor $ [] :panel 2
                  action $ UiStateOp :states cursor $ {} (:keep? false) (:text |old)
                  updated $ apply-ui-state ({}) action
                  merged $ apply-ui-state updated $ UiStateOp :states-merge cursor ({})
                    {} $ :text |next
                assert= (Some action) (read-ui-state-op action)
                assert= (Some action)
                  read-ui-state-op $ app.schema/DispatchOp :states cursor $ {} (:keep? false) (:text |old)
                assert=
                  Result :ok $ {} (:keep? false) (:text |next)
                  app.util/path-get-3 merged :panel 2 :data
                assert= None $ read-ui-state-op $ app.schema/DispatchOp :writer/finish
              :tags $ #{} :unit
            %{} 'TestEntry (:name |plugin-alerts-and-message-ops)
              :code $ quote $ let
                  cursor $ [] :modal 1
                assert=
                  Some $ UiStateOp :states cursor |hello
                  read-ui-state-op $ alerts-schema/Op :states cursor |hello
                assert=
                  Some $ UiStateOp :states cursor |notice
                  read-ui-state-op $ message-schema/Op :states cursor |notice
                assert= None $ read-ui-state-op :not-an-enum
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.client-updater $ :require (app.util :as app-util) (app.schema :as app-schema) (respo-alerts.schema :as alerts-schema) (respo-message.schema :as message-schema)
    'app.client-util $ %{} 'FileEntry
      :defs $ {}
        'UrlParseResultHost $ %{} 'CodeEntry
          :code $ quote $ deftrait UrlParseResultHost (:query 'JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :query |query
          :schema $ quote Trait
        'coord-contains? $ %{} 'CodeEntry
          :code $ quote $ defn coord-contains? (xs ys)
            if (empty? ys) true $ if (empty? xs) false $ if
              = (first xs) (first ys)
              recur (rest xs) (rest ys)
              , false
          :schema $ quote $ Fn (List T) (List T) (-> Bool) (:generics T)
        'expr-many-items? $ %{} 'CodeEntry
          :code $ quote $ defn expr-many-items? (node size)
            match node
              (app.schema/CirruLeafShape _leaf) false
              (app.schema/CirruExprShape expr)
                or
                  >
                    .len $ :data expr
                    , size
                  any?
                    distinct-values $ :data expr
                    fn (child)
                      fn-type $ Fn schema/CirruNode $ -> Bool
                      match child
                        (app.schema/CirruLeafShape _child) false
                        (app.schema/CirruExprShape _child) true
          :schema $ quote $ Fn schema/CirruNode Number (-> Bool)
        'expr? $ %{} 'CodeEntry
          :doc "|a function to detect expression,\nan expression is represented with a record with `CirruExpr`\n"
          :code $ quote $ defn expr? (x)
            match (try-decode-map-as x schema/CirruExprShape)
              (:ok _) true
              (:err _) false
          :schema $ quote $ Fn Input (-> Bool) (:generics Input)
        'leaf? $ %{} 'CodeEntry
          :code $ quote $ defn leaf? (x)
            match (try-decode-map-as x schema/CirruLeafShape)
              (:ok _) true
              (:err _) false
          :schema $ quote $ Fn Input (-> Bool) (:generics Input)
        'parse-query! $ %{} 'CodeEntry
          :code $ quote $ defn parse-query! ()
            let
                parser $ js-cast url-parse $ Fn String Bool (-> UrlParseResultHost)
                url-obj $ parser (location-href) true
              decode-map-as
                calcit.js/to-calcit-data $ url-obj :query
                Map String String
          :schema $ quote $ Fn
            -> $ Map String String
            :features :js-ffi
        'ws-host $ %{} 'CodeEntry
          :code $ quote $ defn ws-host ()
            if
              and (js-present? js/location)
                let
                    location $ js-ffi.browser/location-host
                  not $ blank? $ location :search
              let
                  query $ parse-query!
                println "|Loading from url" query
                str |ws://
                  .unwrap-or (get query |host) |localhost
                  , |: $ match (get query |port)
                    (:some port) port
                    (:none)
                      match (get schema/configs :port)
                        (:none) |6001
                        (:some fallback)
                          match fallback
                            (Number n) (str n)
                            (String s) s
                            (List xs) (str xs)
              , |ws://localhost:6001
          :schema $ quote $ Fn (-> String) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.client-util $ :require (app.config :as config) (|url-parse :default url-parse) (app.schema :as schema)
          js-ffi.browser :refer $ location-href
    'app.comp.about $ %{} 'FileEntry
      :defs $ {}
        'comp-about $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-about ()
            div
              {} $ :class-name $ str-spaced css/global css/fullscreen css/column
              div
                {} $ :class-name $ str-spaced css/flex css/center
                img $ {} (:src |//cdn.tiye.me/logo/cirru.png)
                  :style $ {} (:width 64) (:height 64) (:border-radius |8px)
                space-y 16
                <> "|No connection to server..." $ {} (:font-family "|Josefin Sans") (:font-weight 300) (:font-size 24)
                  :color $ hsl 0 80 60
                div
                  {} $ :style $ {}
                    :color $ hsl 0 0 80
                  <> "|Get editor server running with:"
                  pre $ {} (:innerHTML install-commands) (:class-name |copy-commands)
                    :style $ {} (:cursor :pointer) (:padding "|0 8px")
                    :title "|Click to copy."
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      copy-silently! $ &str:replace install-commands "|$ " |
                      , &unit
              div
                {} (:class-name css/center)
                  :style $ {} (:padding "|8px 8px")
                    :color $ hsl 0 0 50
                comp-md-block "|Calcit Editor is a syntax tree editor of [Cirru Project](http://cirru.org). Read more at [Calcit Editor](https://github.com/calcit-lang/editor).\n" $ {}
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
        'install-commands $ %{} 'CodeEntry (:doc "|copy the commands to use")
          :code $ quote $ def install-commands "|$ npm install -g @calcit/editor\n$ ct\n"
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.about $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp <> span div pre input button img a br
          respo.css :refer $ defstyle
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          respo-md.comp.md :refer $ comp-md-block
          app.util.dom :refer $ copy-silently!
    'app.comp.abstract $ %{} 'FileEntry
      :defs $ {} $ 'comp-abstract
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-abstract (states close-modal!)
            comp-modal close-modal! $ let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                state $ .unwrap-or
                  app.schema/read-optional-text $ app.schema/map-field states :data
                  , |
                submit! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  when
                    not $ blank? state
                    d! $ app.schema/DispatchOp :analyze/abstract-def state
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor None
                    close-modal! d!
                  , &unit
              div ({})
                input $ {}
                  :class-name $ str-spaced style/input |el-abstract
                  :value state
                  :on-input $ fn (event d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op $ -> Unit
                      -> Unit
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ respo.core/event-value event
                  :on-keydown $ fn (event d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op $ -> Unit
                      -> Unit
                    match
                      :key $ respo.core/keyboard-info event
                      |Enter $ submit! d!
                      |Escape $ close-modal! d!
                      _ &unit
                space-y 8
                button $ {} (:class-name style/button) (:inner-text |Submit)
                  :on-click $ fn (_event d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op $ -> Unit
                      -> Unit
                    submit! d!
          :schema $ quote $ Fn app.client-updater/States
            Fn
              Fn *dispatch-op $ -> Unit
              -> Unit
            -> respo.schema/Component
            :features :io :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.abstract $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp <> span div pre input button a
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          app.comp.modal :refer $ comp-modal
          app.keycode :as keycode
          app.schema :as app-schema
    'app.comp.bookmark $ %{} 'FileEntry
      :defs $ {}
        'DataTransferHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DataTransferHost
            .set-data! $ Fn app.comp.bookmark/DataTransferHost String String $ -> Unit
            .get-data $ Fn app.comp.bookmark/DataTransferHost String $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:get-data |getData) (:set-data! |setData)
          :schema $ quote Trait
        'DragEventHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DragEventHost (:data-transfer 'app.comp.bookmark/DataTransferHost)
            .prevent-default! $ Fn app.comp.bookmark/DragEventHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:data-transfer |dataTransfer) (:prevent-default! |preventDefault)
          :schema $ quote Trait
        'comp-bookmark $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-bookmark (bookmark idx selected?)
            div
              {}
                :class-name $ str |stack-bookmark $ if selected? "| selected-bookmark" |
                :draggable true
                :on-click $ on-pick bookmark idx
                :on-dragstart $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  drag-set-data! (:event e) idx
                :on-drop $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  match
                    drag-get-index $ :event e
                    (:some target-idx)
                      if (not= target-idx idx)
                        d! $ app.schema/DispatchOp :writer/move-order $ {} (:from target-idx) (:to idx)
                        , &unit
                    (:none) &unit
                :on-dragover $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  drag-prevent-default! $ :event e
              match bookmark
                (:ns the-ns focus)
                  div
                    {} (:class-name css-bookmark)
                      :style $ {} $ :padding |8px
                    <> |ns style-kind
                    span $ {} (:inner-text the-ns)
                      :class-name $ str-spaced css/font-normal
                      :style $ if selected? style-highlight $ {}
                (:def the-ns the-def focus)
                  div
                    {} $ :class-name css-bookmark
                    div ({})
                      span $ {} (:inner-text the-def)
                        :class-name $ str-spaced css/font-normal
                        :style $ if selected? style-highlight $ {}
                    div
                      {} $ :class-name css/row-middle
                      space-x 4
                      <> the-ns style-minor
          :schema $ quote $ Fn app.bookmark/%bookmark Number Bool (-> respo.schema/Component) (:features :io :js-ffi :state)
        'css-bookmark $ %{} 'CodeEntry
          :code $ quote $ defstyle css-bookmark
            {} $ |$0 $ {} (:line-height |1.2em) (:padding "|4px 8px") (:cursor :pointer) (:position :relative)
              :color $ hsl 0 0 70
              :white-space :nowrap
          :schema $ quote String
        'drag-get-index $ %{} 'CodeEntry
          :code $ quote $ defn drag-get-index (raw-event)
            let
                event $ js-cast raw-event 'app.comp.bookmark/DragEventHost
                transfer $ .-data-transfer event
              match
                parse-float $ .get-data transfer |id
                (:ok index)
                  if
                    and (integer? index) (>= index 0)
                    Some index
                    , None
                (:err _message) None
          :schema $ quote $ Fn respo.dom/DomEvent
            -> $ Option Number
            :features :js-ffi
        'drag-prevent-default! $ %{} 'CodeEntry
          :code $ quote $ defn drag-prevent-default! (raw-event) (.prevent-default! raw-event) &unit
          :schema $ quote $ Fn respo.dom/DomEvent (-> Unit) (:features :js-ffi)
        'drag-set-data! $ %{} 'CodeEntry
          :code $ quote $ defn drag-set-data! (raw-event idx)
            let
                event $ js-cast raw-event 'app.comp.bookmark/DragEventHost
                transfer $ .-data-transfer event
              .set-data! transfer |id $ str idx
              , &unit
          :schema $ quote $ Fn respo.dom/DomEvent Number (-> Unit) (:features :js-ffi)
        'on-pick $ %{} 'CodeEntry
          :code $ quote $ defn on-pick (bookmark idx)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              let
                  event $ js-ffi.browser/mouse-event-host $ :original-event e
                  meta? $ .-meta-key? event
                  alt? $ .-alt-key? event
                cond
                  meta? $ d! $ app.schema/DispatchOp :writer/collapse idx
                  alt? $ d! $ app.schema/DispatchOp :writer/remove-idx idx
                  true $ d! $ app.schema/DispatchOp :writer/point-to idx
              , &unit
          :schema $ quote $ Fn app.bookmark/%bookmark Number (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'style-highlight $ %{} 'CodeEntry
          :code $ quote $ def style-highlight
            {} $ :color $ hsl 0 0 100
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-kind $ %{} 'CodeEntry
          :code $ quote $ def style-kind
            {}
              :color $ hsl 340 80 60
              :font-family ui/font-normal
              :font-size 12
              :margin-right 4
              :vertical-align :middle
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-main $ %{} 'CodeEntry
          :code $ quote $ defstyle style-main
            {} $ |& $ {} (:vertical-align :middle)
              :color $ hsl 0 0 70
          :schema $ quote String
        'style-minor $ %{} 'CodeEntry
          :code $ quote $ defstyle style-minor
            {} $ |& $ {}
              :color $ hsl 0 0 40
              :font-size 12
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.bookmark $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.css :refer $ defstyle
          respo.core :refer $ defcomp <> span div a
          respo.comp.space :refer $ space-x space-y
          app.schema :as app-schema
    'app.comp.changed-files $ %{} 'FileEntry
      :defs $ {}
        'comp-changed-files $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-changed-files (states changed-files)
            div
              {} $ :class-name style-column
              <> |Changes style/title
              respo.core/data-list-> ({})
                -> changed-files (&map:to-list)
                  map $ fn (pair)
                    fn-type $ Fn (Tuple String V)
                      -> $ Tuple String respo.schema/Component
                    let[] (k info) pair $ [] k $ comp-changed-info (app.comp.changed-info/read-change-info info) (assert-type k String)
              if (empty? changed-files)
                div
                  {} $ :class-name $ str-spaced css/font-fancy style-nothing
                  <> "|No changes"
                div ({})
                  a $ {} (:inner-text |Save) (:class-name style/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/DispatchOp :effect/save-files
                  a $ {} (:inner-text |Reset) (:class-name style/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/DispatchOp :ir/reset-files
                      app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states/clear
          :schema $ quote $ Fn app.client-updater/States (Map String V) (-> respo.schema/Component) (:generics V) (:features :io :state)
        'style-column $ %{} 'CodeEntry
          :code $ quote $ defstyle style-column
            {} $ |& $ {} (:overflow :auto) (:padding-top 24) (:padding-bottom 120)
          :schema $ quote String
        'style-nothing $ %{} 'CodeEntry
          :code $ quote $ defstyle style-nothing
            {} $ |& $ {}
              :color $ hsl 0 0 100 0.5
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.changed-files $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.css :refer $ defstyle
          respo.core :refer $ defcomp list-> <> span div pre input button a
          respo.comp.space :refer $ space-x space-y
          app.client-util :as util
          app.style :as style
          app.comp.changed-info :refer $ comp-changed-info
          app.schema :as app-schema
    'app.comp.changed-info $ %{} 'FileEntry
      :defs $ {}
        'ChangeInfo $ %{} 'CodeEntry
          :code $ quote $ def ChangeInfo
            defstruct :ChangeInfo (:ns Tag)
              :defs $ Map String Tag
          :schema $ quote StructDef
        'ChangeKind $ %{} 'CodeEntry
          :code $ quote $ defunion ChangeKind Tag String
          :schema $ quote UnionDef
        'change-label $ %{} 'CodeEntry
          :code $ quote $ defn change-label (kind)
            match kind
              (String name) name
              (Tag namespace-kind)
                if (= namespace-kind :ns) |ns $ raise |Unknown-change-kind
          :schema $ quote $ Fn ChangeKind (-> String)
        'comp-changed-info $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-changed-info (info ns-text)
            div
              {} $ :style style-info
              div ({}) (<> ns-text) (space-x 8)
                span
                  {} $ :class-name |is-minor
                  comp-icon :corner-up-left style-reset $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/DispatchOp :ir/reset-ns ns-text
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states/clear
                space-x 24
                respo.core/show
                  not= :same $ :ns info
                  render-status ns-text :ns $ :ns info
              div
                {} (:class-name css/row-parted)
                  :style $ {} $ :align-items :flex-end
                respo.core/data-list->
                  {} $ :style style-defs
                  map
                    &map:to-list $ :defs info
                    fn (entry)
                      fn-type $ Fn (Tuple String Tag)
                        -> $ Tuple String respo.schema/Element
                      let[] (name status) entry $ [] name $ div ({}) (render-status ns-text name status)
                div ({})
                  comp-icon :save style-reset $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/DispatchOp :effect/save-ns ns-text
          :schema $ quote $ Fn ChangeInfo String (-> respo.schema/Component) (:features :io :state)
        'on-preview $ %{} 'CodeEntry
          :code $ quote $ defn on-preview (ns-text kind status)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              match kind
                (Tag namespace-kind)
                  if (= namespace-kind :ns)
                    d! $ app.schema/DispatchOp :writer/select $ app.schema/BookmarkTarget :ns ns-text
                    raise |Unknown-change-kind
                (String name)
                  d! $ app.schema/DispatchOp :writer/select $ app.schema/BookmarkTarget :def ns-text name
          :schema $ quote $ Fn String ChangeKind Tag (-> app.client-updater/EventHandler) (:features :io :state)
        'on-reset-def $ %{} 'CodeEntry
          :code $ quote $ defn on-reset-def (ns-text kind)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              match kind
                (Tag namespace-kind)
                  if (= namespace-kind :ns)
                    d! $ app.schema/DispatchOp :ir/reset-at $ app.schema/BookmarkTarget :ns ns-text
                    raise |Unknown-change-kind
                (String name)
                  d! $ app.schema/DispatchOp :ir/reset-at $ app.schema/BookmarkTarget :def ns-text name
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states/clear
          :schema $ quote $ Fn String ChangeKind (-> app.client-updater/EventHandler) (:features :io :state)
        'read-change-info $ %{} 'CodeEntry
          :code $ quote $ defn read-change-info (raw)
            let
                fields $ decode-map-as raw $ Map Tag app.schema/WireValue
                ns-val $ match (get fields :ns)
                  (:some v) (decode-map-as v Tag)
                  (:none) :same
                defs-val $ match (get fields :defs)
                  (:some v)
                    decode-map-as v $ Map String Tag
                  (:none)
                    assert-type ({}) (Map String Tag)
              ChangeInfo :ns ns-val :defs defs-val
          :schema $ quote $ Fn Input (-> ChangeInfo) (:generics Input)
          :tests $ [] $ %{} 'TestEntry (:name |wire-changes-and-kind-union)
            :code $ quote $ let
                source $ {} (:ns :changed)
                  :defs $ {} (|keep :added) ("|中文🐈" :removed)
                info $ read-change-info $ .unwrap
                  try-parse-cirru-edn-as (format-cirru-edn source) app.schema/WireValue
              assert= :changed $ :ns info
              assert=
                {} (|keep :added) ("|中文🐈" :removed)
                :defs info
              assert= |ns $ change-label :ns
              assert= "|中文🐈" $ change-label "|中文🐈"
              assert= :same $ :ns $ read-change-info ({})
              assert= ({})
                :defs $ read-change-info $ {}
            :tags $ #{} :unit
        'render-status $ %{} 'CodeEntry
          :code $ quote $ defn render-status (ns-text kind status)
            span
              {} (:style style-status-card)
                :title $ str "|Browse " $ change-label kind
                :on-click $ on-preview ns-text kind status
              <> $ change-label kind
              space-x 8
              <> (to-string status) style-status
              space-x 4
              span
                {} $ :class-name |is-minor
                comp-icon :corner-up-left style-reset $ on-reset-def ns-text kind
          :schema $ quote $ Fn String ChangeKind Tag (-> respo.schema/Element) (:features :io :state)
        'style-defs $ %{} 'CodeEntry
          :code $ quote $ def style-defs
            {} $ :padding-left 16
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-info $ %{} 'CodeEntry
          :code $ quote $ def style-info
            {}
              :background-color $ hsl 0 0 100 0.1
              :padding 8
              :margin-bottom 8
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-reset $ %{} 'CodeEntry
          :code $ quote $ def style-reset
            {} (:text-decoration :underline) (:font-size 12)
              :color $ hsl 220 60 80 0.6
              :cursor :pointer
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-status $ %{} 'CodeEntry
          :code $ quote $ def style-status
            {} (:font-size 12) (:font-family "|Josefin Sans")
              :color $ hsl 160 70 40
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-status-card $ %{} 'CodeEntry
          :code $ quote $ def style-status-card
            {} $ :cursor :pointer
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.changed-info $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp list-> >> <> span div pre input button a
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          feather.core :refer $ comp-icon
          app.schema :as app-schema
    'app.comp.configs $ %{} 'FileEntry
      :defs $ {}
        'comp-configs $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-configs (states configs entries)
            let
                version $ config-text configs :version
                modules $ decode-map-as
                  .unwrap-or (get configs :modules) ([])
                  List String
                modules-plugin $ use-prompt (>> states :modules)
                  {} (:text "|编辑 modules（空格或换行分隔）") (:placeholder |module/calcit.cirru) (:input-class css/font-code) (:multiline? true)
                    :initial $ join-string modules &newline
                init-fn-plugin $ use-prompt (>> states :init-fn)
                  {} (:text "|Set init-fn:")
                    :initial $ config-text configs :init-fn
                    :input-class css/font-code
                reload-fn-plugin $ use-prompt (>> states :reload-fn)
                  {} (:text "|Set reload-fn:")
                    :initial $ config-text configs :reload-fn
                    :input-class css/font-code
              div
                {}
                  :class-name $ str-spaced css/expand css/column
                  :style $ {} $ :padding "|40px 16px 0 16px"
                space-y 8
                div ({}) (render-label "|版本（deps.cirru）:") (space-x 8)
                  <>
                    if (blank? version) "|未声明" version
                    , css/font-code
                  space-x 16
                  <> "|通过 caps version set 更新版本" css/font-code
                div
                  {} $ :class-name css/row
                  render-label |Modules:
                  space-x 8
                  span
                    {} $ :on-click $ fn (event dispatch!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show modules-plugin dispatch! $ fn (raw)
                        fn-type $ Fn String $ -> Unit
                        dispatch! $ app.schema/DispatchOp :configs/update $ {}
                          :modules $ parse-modules $ decode-map-as raw 'String
                        , &unit
                      , &unit
                    render-field $ join-string modules "| "
                div ({}) (render-label |init-fn:) (space-x 8)
                  span
                    {} $ :on-click $ fn (event dispatch!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show init-fn-plugin dispatch! $ fn (raw)
                        fn-type $ Fn String $ -> Unit
                        dispatch! $ app.schema/DispatchOp :configs/update $ {}
                          :init-fn $ decode-map-as raw 'String
                        , &unit
                      , &unit
                    render-field $ config-text configs :init-fn
                div ({}) (render-label |reload-fn:) (space-x 8)
                  span
                    {} $ :on-click $ fn (event dispatch!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show reload-fn-plugin dispatch! $ fn (raw)
                        fn-type $ Fn String $ -> Unit
                        dispatch! $ app.schema/DispatchOp :configs/update $ {}
                          :reload-fn $ decode-map-as raw 'String
                        , &unit
                      , &unit
                    render-field $ config-text configs :reload-fn
                pre
                  {} $ :style $ {} (:max-width |100%) (:overflow :auto)
                    :color $ hsl 0 0 60
                  code $ {} $ :inner-text (format-cirru-edn configs)
                comp-entries states entries
                .ui modules-plugin
                .ui init-fn-plugin
                .ui reload-fn-plugin
          :schema $ quote $ Fn app.client-updater/States (Map Tag app.schema/WireValue)
            Map String $ Map Tag app.schema/WireValue
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-entries $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-entries (states entries)
            let
                plugin $ use-prompt (>> states :entries-code)
                  {} (:text "|编辑命名入口（已有入口未展示的元数据会保留）")
                    :initial $ format-cirru-edn entries
                    :placeholder "|{} ..."
                    :input-style $ {} $ :font-family ui/font-code
                    :multiline? true
              div ({})
                pre $ {}
                  :style $ {} (:max-width |100%) (:overflow :auto)
                    :color $ hsl 0 0 60
                  :inner-text $ format-cirru-edn entries
                button $ {} (:class-name style/button) (:inner-text |Edit)
                  :on-click $ fn (event dispatch!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    .show plugin dispatch! $ fn (raw)
                      fn-type $ Fn String $ -> Unit
                      match
                        try-parse-cirru-edn-as raw $ Map String $ Map Tag app.schema/WireValue
                        (:ok parsed)
                          dispatch! $ app.schema/DispatchOp :configs/update-entries $ [] (assert-type :reset app.schema/WireValue) (assert-type parsed app.schema/WireValue)
                        (:err err) (eprintln err)
                      , &unit
                    , &unit
                .ui plugin
          :schema $ quote $ Fn app.client-updater/States
            Map String $ Map Tag app.schema/WireValue
            -> respo.schema/Component
            :features :io :js-ffi :state
            :open :decode
        'config-text $ %{} 'CodeEntry
          :code $ quote $ defn config-text (configs key)
            .unwrap-or
              app.schema/read-optional-text $ get configs key
              , |
          :schema $ quote $ Fn (Map Tag V) Tag (-> String) (:generics V)
        'parse-modules $ %{} 'CodeEntry
          :code $ quote $ defn parse-modules (text)
            filter-not
              mapcat (split-lines text)
                fn (line)
                  fn-type $ Fn String $ -> (List String)
                  map
                    split (&str:replace line "|\t" "| ") "| "
                    , trim
              , blank?
          :schema $ quote $ Fn String
            -> $ List String
          :tests $ [] $ %{} 'TestEntry (:name |module-lines-and-whitespace)
            :code $ quote $ assert= ([] |one/ |two/ |three/) (parse-modules "|  one/\n two/\tthree/\n")
            :tags $ #{} :unit
        'render-field $ %{} 'CodeEntry
          :code $ quote $ defn render-field (value)
            <>
              if (blank? value) |- value
              str-spaced css/font-code style-value
          :schema $ quote $ Fn String (-> respo.schema/Element)
        'render-label $ %{} 'CodeEntry
          :code $ quote $ defn render-label (title) (<> title css/font-fancy)
          :schema $ quote $ Fn String (-> respo.schema/Element)
        'style-value $ %{} 'CodeEntry
          :code $ quote $ defstyle style-value
            {} $ |& $ {} (:cursor :pointer)
              :color $ hsl 200 90 80
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.configs $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> span div a pre code button
          respo.comp.space :refer $ space-x space-y
          cirru-edn.core :as cirru-edn
          respo-alerts.core :refer $ use-prompt
          app.style :as style
          respo.css :refer $ defstyle
          app.schema :as app-schema
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc "|respo UI main entry")
          :code $ quote $ defcomp comp-container (states maybe-store)
            match maybe-store
              (:none)
                div ({}) (comp-about)
              (:some store)
                let
                    states $ bind-states-value-op states $ fn (cursor next-state)
                      app.schema/DispatchOp :states
                        decode-map-as cursor $ List app.schema/WireValue
                        decode-map-as next-state app.schema/WireValue
                    session $ match (get store :session)
                      (:some v)
                        decode-map-as v $ Map Tag app.schema/WireValue
                      (:none)
                        assert-type ({}) (Map Tag app.schema/WireValue)
                    writer $ match (get session :writer)
                      (:some v)
                        decode-map-as v $ Map Tag app.schema/WireValue
                      (:none)
                        assert-type ({}) (Map Tag app.schema/WireValue)
                    router $ match (get store :router)
                      (:none) (app.schema/RouterPayload :login)
                      (:some value) (read-route value)
                    theme $ match (get store :user)
                      (:some u)
                        match (app.util/wire-get u :theme)
                          (:some t) (app.comp.theme-menu/read-theme t)
                          (:none) None
                      (:none) None
                    picker-mode? $ .some? $ get writer :picker-mode
                  div
                    {} $ :class-name $ str-spaced css/global css/fullscreen css/column style-container
                    if (not picker-mode?)
                      Some $ comp-header (>> states :header)
                        decode-map-as (&enum:nth router 0) Tag
                        decode-map-as
                          .unwrap-or (get store :logged-in?) false
                          , Bool
                        decode-map-as
                          .unwrap-or (get store :stats) (app.util/empty-wire-map)
                          Map Tag app.schema/WireValue
                      , None
                    if
                      = (get store :recovery-mode) (Some true)
                      Some $ div
                        {} $ :style $ {} (:padding |12px) (:background-color |#fff1cd) (:color |#612f00)
                        <> "|Recovery view: source and archive saving are disabled. Copy the pending edits elsewhere before closing; changes made here will not be saved."
                      , None
                    div
                      {} $ :class-name $ str-spaced css/row css/expand
                      if
                        decode-map-as
                          .unwrap-or (get store :logged-in?) false
                          , Bool
                        match router
                          (:profile d)
                            div ({})
                              comp-profile (>> states :profile)
                                decode-map-as
                                  .unwrap-or (get store :user) (app.util/empty-wire-map)
                                  Map Tag app.schema/WireValue
                                decode-map-as
                                  .unwrap-or (get session :id) |
                                  , String
                                decode-map-as d $ Map Tag app.schema/WireValue
                          (:files d)
                            div ({})
                              comp-page-files (>> states :files)
                                app.schema/read-optional-text $ get writer :selected-ns
                                decode-map-as d $ Map Tag app.schema/WireValue
                          (:graph d)
                            div ({})
                              let
                                  fields $ decode-map-as d $ Map Tag app.schema/WireValue
                                comp-deps-graph (>> states :graph)
                                  decode-map-as
                                    .unwrap-or (get fields :package) |
                                    , String
                                  decode-map-as
                                    .unwrap-or (get fields :configs) (app.util/empty-wire-map)
                                    Map Tag app.schema/WireValue
                                  decode-map-as
                                    .unwrap-or (get fields :entries) (app.util/empty-wire-map)
                                    Map String app.schema/WireValue
                                  app.schema/read-dependency-map $ .unwrap-or (get fields :deps-dict) (app.util/empty-wire-map)
                                  decode-map-as
                                    .unwrap-or (get fields :writer) (app.util/empty-wire-map)
                                    Map Tag app.schema/WireValue
                          (:editor d)
                            div ({})
                              comp-page-editor (>> states :editor)
                                app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) (app.util/empty-wire-list)
                                decode-map-as d $ Map Tag app.schema/WireValue
                                decode-map-as
                                  .unwrap-or (get writer :pointer) 0
                                  , Number
                                , picker-mode? theme
                          (:search d)
                            div ({})
                              comp-search (>> states :search) (app.bookmark/read-bookmarks d)
                          (:watching d)
                            div ({})
                              comp-watching (>> states :watching) (app.comp.watching/read-watching-frame d)
                                app.comp.theme-menu/read-theme $ .unwrap-or (get session :theme) :star-trail
                          (:configs d)
                            div ({})
                              comp-configs (>> states :configs)
                                decode-map-as
                                  .unwrap-or
                                    get
                                      decode-map-as d $ Map Tag app.schema/WireValue
                                      , :configs
                                    app.util/empty-wire-map
                                  Map Tag app.schema/WireValue
                                decode-map-as
                                  .unwrap-or
                                    get
                                      decode-map-as d $ Map Tag app.schema/WireValue
                                      , :entries
                                    app.util/empty-wire-map
                                  Map String $ Map Tag app.schema/WireValue
                          _ $ div ({})
                            div ({})
                              <> $ str "|404 page: " $ to-lispy-string router
                        div ({})
                          match router
                            (:watching d)
                              comp-watching (>> states :watching) (app.comp.watching/read-watching-frame d)
                                app.comp.theme-menu/read-theme $ .unwrap-or (get session :theme) :star-trail
                            _ $ comp-login $ >> states :login
                    if dev?
                      Some $ comp-inspect |Session store style-inspector
                      , None
                    ; when dev? $ comp-inspect "|Router data" states $ merge style-inspector
                      {} $ :left 100
                    comp-messages $ decode-map-as
                      .unwrap-or (get session :notifications) (app.util/empty-wire-list)
                      List $ Map Tag app.schema/NotificationField
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue)
            Option $ Map Tag app.schema/WireValue
            -> respo.schema/Component
            :features :io :js-ffi :state
        'read-route $ %{} 'CodeEntry
          :code $ quote $ defn read-route (value)
            match (try-decode-map-as value app.schema/RouterPayload)
              (:ok rp) rp
              (:err _e) (app.schema/RouterPayload :login)
          :schema $ quote $ Fn app.schema/WireValue (-> app.schema/RouterPayload)
        'style-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-container
            {} $ |& $ {} (:background-color :black) (:color :white)
          :schema $ quote String
        'style-inspector $ %{} 'CodeEntry
          :code $ quote $ def style-inspector
            {} (:bottom 40) (:left 0) (:max-width |100%)
              :background-color $ hsl 0 0 50
              :color :black
              :opacity 1
              :z-index 100
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> div span
          respo.css :refer $ defstyle
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.comp.header :refer $ comp-header
          app.comp.profile :refer $ comp-profile
          app.comp.login :refer $ comp-login
          app.comp.page-files :refer $ comp-page-files
          app.comp.page-editor :refer $ comp-page-editor
          app.comp.page-members :refer $ comp-page-members
          app.comp.search :refer $ comp-search
          app.comp.messages :refer $ comp-messages
          app.comp.watching :refer $ comp-watching
          app.comp.about :refer $ comp-about
          app.comp.configs :refer $ comp-configs
          app.config :refer $ dev?
          app.comp.about :as about
          app.comp.graph :refer $ comp-deps-graph
          app.schema :as app-schema
          app.util :as app-util
          respo.hooks :refer $ bind-states-value-op
    'app.comp.draft-box $ %{} 'FileEntry
      :defs $ {}
        'comp-draft-box $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-draft-box (states expr focus close-modal!)
            let
                cursor $ respo.core/state-cursor states
                close! $ fn (dispatch!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor None
                  close-modal! dispatch!
                  , &unit
              comp-modal close! $ match (app.schema/node-at-path expr focus)
                (:none)
                  span $ {} (:class-name css-wrong) (:inner-text "|The selected source node no longer exists.")
                    :on-click $ fn (_event dispatch!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      close! dispatch!
                (:some node)
                  let
                      expression? $ match node
                        (app.schema/CirruExprShape _expr) true
                        (app.schema/CirruLeafShape _leaf) false
                      state $ read-draft-state states node
                    div
                      {} $ :class-name css/column
                      div
                        {} $ :style style-original
                        if expression? (<> "|Cirru Mode" style-mode)
                          textarea $ {} (:spellcheck false) (:class-name css-text)
                            :value $ draft-text node
                      space-y 8
                      textarea $ {}
                        :class-name $ str-spaced |el-draft-box css-draft-area
                        :value state
                        :on-input $ fn (event dispatch!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn *dispatch-op $ -> Unit
                            -> Unit
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ respo.core/event-value event
                          , &unit
                        :on-keydown $ fn (event dispatch!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn *dispatch-op $ -> Unit
                            -> Unit
                          let
                              keyboard $ respo.core/keyboard-info event
                              key $ :key keyboard
                            cond
                                = key |Escape
                                close! dispatch!
                              (and (:meta? keyboard) (or (= key |s) (= key |S)))
                                do
                                  .prevent-default! $ :event event
                                  submit-draft! expression? state cursor close-modal! true dispatch!
                              true &unit
                          , &unit
                      space-y 8
                      div
                        {} $ :class-name $ str-spaced css/row style-toolbar
                        button $ {} (:class-name style/button) (:inner-text |Apply)
                          :on-click $ on-submit expression? state cursor close-modal! false
                        button $ {} (:class-name style/button) (:inner-text |Submit)
                          :on-click $ on-submit expression? state cursor close-modal! true
          :schema $ quote $ Fn app.client-updater/States app.schema/CirruNode (List String)
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
            -> respo.schema/Component
            :features :io :js-ffi :state
        'css-draft-area $ %{} 'CodeEntry
          :code $ quote $ defstyle css-draft-area
            {} $ |$0 $ {}
              :background-color $ hsl 0 0 100 0.2
              :min-height 320
              :line-height |1.6em
              :min-width 960
              :color :white
              :font-family ui/font-code
              :font-size 14
              :outline :none
              :border :none
              :padding 8
              :min-width 800
              :vertical-align :top
          :schema $ quote String
        'css-text $ %{} 'CodeEntry
          :code $ quote $ defstyle css-text
            {} $ |$0 $ {} (:font-family ui/font-code) (:color :white) (:padding "|8px 8px") (:height 60) (:display :block) (:width |100%)
              :background-color $ hsl 0 0 100 0.2
              :outline :none
              :border :none
              :font-size 14
              :padding 8
              :min-width 800
              :vetical-align :top
          :schema $ quote String
        'css-wrong $ %{} 'CodeEntry
          :code $ quote $ defstyle css-wrong
            {} $ |$0 $ {} (:color :red) (:font-size 24) (:font-weight 100) (:font-family "|Josefin Sans") (:cursor :pointer)
          :schema $ quote String
        'draft-text $ %{} 'CodeEntry
          :code $ quote $ defn draft-text (node)
            match node
              (app.schema/CirruExprShape expr)
                format-cirru
                  [] $ app.schema/expr->syntax expr
                  , false
              (app.schema/CirruLeafShape leaf) (:text leaf)
          :schema $ quote $ Fn app.schema/CirruNode (-> String)
        'on-submit $ %{} 'CodeEntry
          :code $ quote $ defn on-submit (expression? text cursor close-modal! close?)
            fn (_event dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              submit-draft! expression? text cursor close-modal! close? dispatch!
              , &unit
          :schema $ quote $ Fn Bool String (List respo.schema/CoordKey)
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
            , Bool (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'parse-draft-expression $ %{} 'CodeEntry
          :code $ quote $ defn parse-draft-expression (text)
            let
                forms $ decode-map-as (parse-cirru-list text)
                  List $ List app.schema/CirruSyntax
              if
                not= 1 $ .len forms
                raise "|Draft requires exactly one Cirru expression; other forms were not saved."
                match (first forms)
                  (:some form) form
                  (:none)
                    raise "|Draft requires exactly one Cirru expression; other forms were not saved."
          :schema $ quote $ Fn String
            -> $ List app.schema/CirruSyntax
          :tests $ [] $ %{} 'TestEntry (:name |one-expression-roundtrip-and-empty-draft-state)
            :code $ quote $ let
                syntax $ [] |defn |run ([]) |true
                node $ app.schema/syntax->node syntax |source 0
                text $ draft-text node
              assert= syntax $ parse-draft-expression text
              assert= text $ read-draft-state
                {} $ :data None
                , node
              assert= | $ read-draft-state
                {} $ :data |
                , node
              assert= true $ try
                do (parse-draft-expression "|a\nb") false
                fn (_error) true
            :tags $ #{} :unit
        'read-draft-state $ %{} 'CodeEntry
          :code $ quote $ defn read-draft-state (states node)
            match
              app.schema/read-optional-text $ app.schema/map-field states :data
              (:none) (draft-text node)
              (:some text) text
          :schema $ quote $ Fn app.client-updater/States app.schema/CirruNode (-> String)
        'style-mode $ %{} 'CodeEntry
          :code $ quote $ def style-mode
            {}
              :color $ hsl 0 0 100 0.6
              :background-color $ hsl 300 50 50 0.6
              :padding "|0 8px"
              :font-size 12
              :border-radius |4px
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-original $ %{} 'CodeEntry
          :code $ quote $ def style-original
            {} (:max-height 240) (:overflow :auto)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-toolbar $ %{} 'CodeEntry
          :code $ quote $ defstyle style-toolbar
            {} $ |& $ {} (:justify-content :flex-end)
          :schema $ quote String
        'submit-draft! $ %{} 'CodeEntry
          :code $ quote $ defn submit-draft! (expression? text cursor close-modal! close? dispatch!)
            if expression?
              dispatch! $ app.schema/DispatchOp :ir/draft-expr $ parse-draft-expression text
              dispatch! $ app.schema/DispatchOp :ir/update-leaf $ {} (:text text)
                :at $ now!
            when close?
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor None
              close-modal! dispatch!
            , &unit
          :schema $ quote $ Fn Bool String (List respo.schema/CoordKey)
            Fn
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
            , Bool
              Fn *dispatch-op (-> Unit) (:features :io :state)
              -> Unit
              :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.draft-box $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp <> span div textarea pre button a
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          app.comp.modal :refer $ comp-modal
          app.style :as style
          app.util :refer $ tree->cirru now! expr?
          app.keycode :as keycode
          app.schema :as app-schema
    'app.comp.expr $ %{} 'FileEntry
      :defs $ {}
        'comp-expr $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-expr
            states expr focus coord others tail? layout-mode readonly? picker-mode? theme depth
            let
                focused? $ = focus coord
                focus-in? $ coord-contains? focus coord
                sorted-children $ sort
                  &map:to-list $ :data expr
                  fn (a b)
                    fn-type $ Fn (Tuple String app.schema/CirruNode) (Tuple String app.schema/CirruNode) (-> Number)
                    &compare (nth a 0) (nth b 0)
                first-id $ .map (first sorted-children)
                  fn (pair)
                    fn-type $ Fn (Tuple String app.schema/CirruNode) (-> String)
                    nth pair 0
                last-id $ .map (last sorted-children)
                  fn (pair)
                    fn-type $ Fn (Tuple String app.schema/CirruNode) (-> String)
                    nth pair 0
              respo.core/data-list->
                {} (:tab-index 0)
                  :class-name $ str-spaced |comp-expr style-expr (base-style-expr theme) (if focused? |cirru-focused |)
                  :style $ decide-expr-theme expr (includes? others coord) focused? focus-in? tail? layout-mode (.len coord) depth theme
                  :on $ if readonly?
                    {} $ :click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      when picker-mode?
                        app.util.dom/prevent-default! $ :event e
                        d! $ app.schema/DispatchOp :writer/pick-node $ tree->cirru expr
                      , &unit
                    {}
                      :keydown $ on-keydown coord expr picker-mode?
                      :click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        if picker-mode?
                          do
                            app.util.dom/prevent-default! $ :event e
                            d! $ app.schema/DispatchOp :writer/pick-node $ tree->cirru expr
                          d! $ app.schema/DispatchOp :writer/focus coord
                loop
                    result $ assert-type ([])
                      List $ Tuple String respo.schema/Component
                    children sorted-children
                    prev-mode :inline
                  match (first children)
                    (:none) result
                    (:some pair)
                      let[] (k child) pair $ let
                          child-coord $ conj coord k
                          partial-others $ filter others $ fn (x) (coord-contains? x child-coord)
                          mode $ match child
                            (app.schema/CirruLeafShape _leaf) :inline
                            (app.schema/CirruExprShape nested)
                              if (expr-many-items? nested 6) :block $ match prev-mode (:inline :inline-block)
                                :inline-block $ if (expr-many-items? nested 2) :block :inline-block
                                _ :block
                          rendered $ match child
                            (app.schema/CirruLeafShape leaf)
                              comp-leaf (>> states k) leaf focus child-coord (includes? partial-others child-coord)
                                = first-id $ Some k
                                , readonly? picker-mode? theme
                            (app.schema/CirruExprShape nested)
                              comp-expr (>> states k) nested focus child-coord partial-others
                                = last-id $ Some k
                                , mode readonly? picker-mode? theme $ inc depth
                        recur
                          conj result $ assert-type ([] k rendered) (Tuple String respo.schema/Component)
                          rest children
                          , mode
          :schema $ quote $ Fn app.client-updater/States app.schema/CirruExprShape (List String) (List String)
            Set $ List String
            , Bool Tag Bool Bool Tag Number (-> respo.schema/Component) (:features :io :js-ffi :state)
        'on-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-keydown (coord expr picker-mode?)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              let
                  event $ js-ffi.browser/keyboard-event-host $ :original-event e
                  shift? $ .unwrap-or
                    js-nullish->option $ :shift? e
                    , false
                  meta? $ or
                    .unwrap-or
                      js-nullish->option $ :meta? e
                      , false
                    .unwrap-or
                      js-nullish->option $ :ctrl? e
                      , false
                  alt? $ .unwrap-or
                    js-nullish->option $ :alt? e
                    , false
                  code $ .unwrap-or
                    js-nullish->option $ :key-code e
                    , 0
                cond
                    and meta? $ = code keycode/enter
                    d! $ if shift? (app.schema/DispatchOp :ir/append-leaf None) (app.schema/DispatchOp :ir/prepend-leaf None)
                  (and meta? (= code keycode/enter))
                    d! $ app.schema/DispatchOp :ir/prepend-leaf None
                  (= code keycode/enter)
                    if (empty? coord)
                      d! $ app.schema/DispatchOp :ir/prepend-leaf None
                      d! $ if shift? (app.schema/DispatchOp :ir/expr-before None) (app.schema/DispatchOp :ir/expr-after None)
                  (= code keycode/backspace)
                    d! $ app.schema/DispatchOp :ir/delete-node None
                  (= code keycode/space)
                    do
                      d! $ if shift? (app.schema/DispatchOp :ir/leaf-before None) (app.schema/DispatchOp :ir/leaf-after None)
                      .prevent-default! event
                  (= code keycode/tab)
                    do
                      d! $ if shift? (app.schema/DispatchOp :ir/unindent) (app.schema/DispatchOp :ir/indent)
                      .prevent-default! event
                  (= code keycode/up)
                    do
                      if
                        not $ empty? coord
                        d! $ app.schema/DispatchOp :writer/go-up
                      .prevent-default! event
                  (= code keycode/down)
                    do
                      d! $ app.schema/DispatchOp :writer/go-down $ {} (:tail? shift?)
                      .prevent-default! event
                  (and meta? alt? (= code keycode/left))
                    do
                      d! $ app.schema/DispatchOp :ir/swap-left
                      .prevent-default! event
                  (= code keycode/left)
                    do
                      d! $ app.schema/DispatchOp :writer/go-left
                      .prevent-default! event
                  (= code keycode/right)
                    do
                      d! $ app.schema/DispatchOp :writer/go-right
                      .prevent-default! event
                  (and meta? (= code keycode/c))
                    do-copy-logics! d!
                      format-cirru $ [] $ app.schema/expr->syntax expr
                      , |Copied!
                  (and meta? (= code keycode/x))
                    do
                      do-copy-logics! d!
                        format-cirru $ [] $ app.schema/expr->syntax expr
                        , |Copied!
                      d! $ app.schema/DispatchOp :ir/delete-node None
                  (and meta? (= code keycode/v))
                    on-paste! d!
                  (and meta? (= code keycode/b))
                    d! $ app.schema/DispatchOp :ir/duplicate None
                  (and meta? (= code keycode/d))
                    do
                      if shift?
                        let
                            tree $ app.schema/expr->syntax expr
                          match
                              first tree
                              , .and-then $ fn (head)
                                fn-type $ Fn app.schema/CirruSyntax $ -> (Option String)
                                match head
                                  (String name) (Some name)
                                  (List _children) None
                            (:some name)
                              d! $ app.schema/DispatchOp :analyze/goto-def $ {} (:text name) (:forced? true)
                                :args $ slice tree 1
                            (:none)
                              d! $ app.schema/DispatchOp :notify/push-message $ [] :warn "|Can not create a function!"
                        do
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :manual-state/abstract
                          js/setTimeout $ fn () $ match (js-ffi.browser/query-selector |.el-abstract)
                            (:some el) (js-ffi.browser/element-focus! el)
                            (:none) &unit
                      .prevent-default! event
                  (and meta? (= code keycode/slash) (not shift?))
                    d! $ app.schema/DispatchOp :ir/toggle-comment
                  (and picker-mode? (= code keycode/escape))
                    d! $ app.schema/DispatchOp :writer/picker-mode
                  (and meta? alt? (= code keycode/num-4))
                    d! $ app.schema/DispatchOp :ir/fold-to-end
                  true $ do
                    ; println |Keydown $ :key-code e
                    on-window-keydown event d!
              , &unit
          :schema $ quote $ Fn (List String) app.schema/CirruExprShape Bool (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'style-expr $ %{} 'CodeEntry
          :code $ quote $ defstyle style-expr
            {}
              |& $ {}
              |&.cirru-focused $ {} $ :animation "|border-blinking 1s ease infinite normal"
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.expr $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp list-> >> <> span div a
          respo.comp.space :refer $ space-x space-y
          app.keycode :as keycode
          app.comp.leaf :refer $ comp-leaf
          app.client-util :refer $ coord-contains? leaf? expr? expr-many-items?
          app.util.shortcuts :refer $ on-window-keydown on-paste!
          app.theme :refer $ decide-expr-theme base-style-expr
          app.util :refer $ tree->cirru
          app.util.dom :refer $ do-copy-logics!
          bisection-key.util :refer $ get-min-key get-max-key
          app.schema :refer $ CirruLeaf CirruExpr
          respo.css :refer $ defstyle
    'app.comp.file-replacer $ %{} 'FileEntry
      :defs $ {} $ 'comp-file-replacer
        %{} 'CodeEntry
          :code $ quote $ defcomp comp-file-replacer (states file templates)
            let
                cursor $ respo.core/state-cursor states
                initial-view $ app.source/export-cli-file file templates
                state $ respo.core/pick-state states 'String initial-view
              comp-modal
                fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  d! $ app.schema/DispatchOp :writer/draft-ns None
                div
                  {} $ :style ui/column
                  textarea $ {} (:value state) (:class-name style/input)
                    :style $ {} (:width 800) (:height 400) (:white-space :pre) (:line-height |20px)
                    :on-input $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ decode-map-as (:value e) 'String
                  space-y 8
                  div
                    {} (:class-name css/row)
                      :style $ {} $ :justify-content :flex-end
                    button $ {} (:inner-text |Submit) (:class-name style/button)
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op $ -> Unit
                          -> Unit
                        when (not= state initial-view)
                          let
                              imported $ app.source/import-cli-file state | 0
                            d! $ app.schema/DispatchOp :ir/replace-file $ :source-view imported
                        app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor None
                        d! $ app.schema/DispatchOp :writer/draft-ns None
          :schema $ quote $ Fn app.client-updater/States app.schema/FileEntry (Map Tag String) (-> respo.schema/Component) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.file-replacer $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> span div pre input button a textarea
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          app.comp.modal :refer $ comp-modal
          app.schema :as app-schema
    'app.comp.gen-code-box $ %{} 'FileEntry
      :defs $ {}
        '%gen-code-box-action $ %{} 'CodeEntry
          :code $ quote $ def %gen-code-box-action %gen-code-box-action0
          :schema $ quote EnumDef
        '%gen-code-box-action0 $ %{} 'CodeEntry
          :code $ quote $ def %gen-code-box-action0
            defenum %gen-code-box-action0 (:impls GenCodeBoxActionTrait)
              :plugin
                Fn $ -> $ Option respo.schema/Component
                Fn
                  Fn *dispatch-op $ -> Unit
                  -> Unit
                Fn
                  Fn *dispatch-op $ -> Unit
                  -> Unit
          :schema $ quote EnumDef
        'CodeBoxState $ %{} 'CodeEntry
          :code $ quote $ defstruct CodeBoxState (:show? Bool)
          :schema $ quote StructDef
        'GenCodeBoxActionImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl %gen-code-box-action0 GenCodeBoxActionTrait
            .render $ fn (self)
              fn-type $ Fn app.comp.gen-code-box/%gen-code-box-action0 $ -> (Option respo.schema/Component)
              match self $
                :plugin render open reset-state
                render
            .open $ fn (self d!)
              fn-type $ Fn app.comp.gen-code-box/%gen-code-box-action0
                Fn *dispatch-op $ -> Unit
                -> Unit
              match self $
                :plugin render open reset-state
                open d!
            .reset-state $ fn (self d!)
              fn-type $ Fn app.comp.gen-code-box/%gen-code-box-action0
                Fn *dispatch-op $ -> Unit
                -> Unit
              match self $
                :plugin render open reset-state
                reset-state d!
          :schema $ quote Impl
        'GenCodeBoxActionTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait GenCodeBoxActionTrait
            .render $ Fn app.comp.gen-code-box/%gen-code-box-action0 $ -> (Option respo.schema/Component)
            .open $ Fn app.comp.gen-code-box/%gen-code-box-action0
              Fn *dispatch-op $ -> Unit
              -> Unit
            .reset-state $ Fn app.comp.gen-code-box/%gen-code-box-action0
              Fn *dispatch-op $ -> Unit
              -> Unit
          :schema $ quote Trait
        'open-gen-code-box! $ %{} 'CodeEntry
          :code $ quote $ defn open-gen-code-box! (plugin d!) (.open plugin d!)
          :schema $ quote $ Fn app.comp.gen-code-box/%gen-code-box-action
            Fn *dispatch-op $ -> Unit
            -> Unit
        'render-gen-code-box $ %{} 'CodeEntry
          :code $ quote $ defn render-gen-code-box (plugin) (.render plugin)
          :schema $ quote $ Fn app.comp.gen-code-box/%gen-code-box-action
            -> $ Option respo.schema/Component
        'reset-gen-code-box! $ %{} 'CodeEntry
          :code $ quote $ defn reset-gen-code-box! (plugin d!) (.reset-state plugin d!)
          :schema $ quote $ Fn app.comp.gen-code-box/%gen-code-box-action
            Fn *dispatch-op $ -> Unit
            -> Unit
        'style-panel $ %{} 'CodeEntry
          :code $ quote $ defstyle style-panel
            {} $ |& $ {} (:width 600)
              :background-color $ hsl 0 0 100
              :border-radius |6px
          :schema $ quote String
        'use-gen-code-box $ %{} 'CodeEntry
          :code $ quote $ defn use-gen-code-box (states expr focus)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                state $ decode-map-as
                  merge
                    {} $ :show? false
                    app.schema/open-state-fields $ .unwrap-or (app.schema/map-field states :data) ({})
                  , CodeBoxState
                selected $ app.schema/node-at-path expr focus
                close-modal! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc
                    assert-type ({}) (Map app.schema/WireValue app.schema/WireValue)
                    , :show? false
                adapt-d! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> $ Fn Any $ -> Unit
                  fn (boxed)
                    fn-type $ Fn Any $ -> Unit
                    match (app.client-updater/read-ui-state-op boxed)
                      (:some action) (app.client-updater/dispatch-ui! action)
                      (:none) &unit
                plugin-code-gen $ use-gen-code (>> states :gen-code)
                  fn ()
                    fn-type $ Fn $ -> String
                    match selected
                      (:some node)
                        format-cirru $ [] $ app.schema/node->syntax node
                      (:none) |
                  fn (code _d!)
                    fn-type $ Fn String
                      Fn Any $ -> Unit
                      -> Unit
                    match
                      first $ parse-cirru-list code
                      (:some syntax)
                        do
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc
                            assert-type ({}) (Map app.schema/WireValue app.schema/WireValue)
                            , :show? false
                          , &unit
                      (:none) (raise |Expected-generated-expression)
              %gen-code-box-action0 :plugin
                fn ()
                  fn-type $ Fn $ -> (Option respo.schema/Component)
                  if (:show? state)
                    Some $ comp-modal
                      fn (d!)
                        fn-type $ Fn
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                        .reset-state plugin-code-gen $ adapt-d! d!
                        close-modal! d!
                      match selected
                        (:none)
                          span $ {} (:class-name |) (:inner-text "|Does not edit expression!")
                            :on-click $ fn (_event d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state
                              close-modal! d!
                        (:some _node)
                          div
                            {} $ :class-name $ str-spaced css/column style-panel
                            .render plugin-code-gen
                    , None
                fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc
                    assert-type ({}) (Map app.schema/WireValue app.schema/WireValue)
                    , :show? true
                fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                  .reset-state plugin-code-gen $ adapt-d! d!
          :schema $ quote $ Fn app.client-updater/States app.schema/CirruNode (List String) (-> app.comp.gen-code-box/%gen-code-box-action) (:features :io :js-ffi :state) (:open :decode)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.gen-code-box $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp <> >> span div textarea pre button a
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          app.comp.modal :refer $ comp-modal
          app.style :as style
          app.util :refer $ tree->cirru now! expr?
          app.keycode :as keycode
          gen-code.core :refer $ use-gen-code
          app.schema :as app-schema
    'app.comp.graph $ %{} 'FileEntry
      :defs $ {}
        'comp-deps-graph $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-deps-graph (states pkg configs entries deps-dict writer)
            let
                init-fn $ .unwrap-or
                  app.schema/read-optional-text $ get configs :init-fn
                  , |
                pair $ split init-fn |/
                that-ns $ .unwrap-or (.get pair 0) |
                that-def $ .unwrap-or (.get pair 1) |
                cursor $ match (app.schema/map-field states :cursor)
                  (:some c)
                    decode-map-as c $ List respo.schema/CoordKey
                  (:none)
                    assert-type ([]) (List respo.schema/CoordKey)
                state $ match (app.schema/map-field states :data)
                  (:some present)
                    decode-map-as present $ Map Tag String
                  (:none)
                    {}
                      :ns $ .unwrap-or (.get pair 0) |
                      :def $ .unwrap-or (.get pair 1) |
                selected-ns $ decode-map-as
                  .unwrap-or (get state :ns) |
                  , String
                selected-def $ decode-map-as
                  .unwrap-or (get state :def) |
                  , String
                plugin-entries $ use-modal-menu (>> states :entries-menu)
                  {} (:title |Entries)
                    :style $ {} $ :width 300
                    :backdrop-style $ {}
                    :items $ concat
                      [] $ app.schema/GraphItem :item (app.schema/DependencyKey :def that-ns that-def) (decode-map-as init-fn String)
                      -> entries distinct-entry-configs $ map $ fn (conf)
                        let
                            pair $ split
                              decode-map-as
                                .unwrap-or
                                  get
                                    decode-map-as conf $ Map Tag app.schema/WireValue
                                    , :init-fn
                                  , |
                                , String
                              , |/
                          app.schema/GraphItem :item
                            app.schema/DependencyKey :def
                              .unwrap-or (.get pair 0) |
                              .unwrap-or (.get pair 1) |
                            decode-map-as
                              .unwrap-or
                                get
                                  decode-map-as conf $ Map Tag app.schema/WireValue
                                  , :init-fn
                                , |
                              , String
                    :on-result $ fn (result d!)
                      match
                        match (decode-map-as result app.schema/GraphItem)
                          (:item target _label) target
                        (:def a-ns a-def)
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                            {} (:ns a-ns) (:def a-def)
                        (:reference _ns _def) &unit
                bookmark $ app.util/to-bookmark $ Some writer
              [] (effect-navigate bookmark)
                div
                  {} $ :style $ {} (:padding-right 24)
                  div
                    {} $ :style $ {} (:padding "|4px 16px")
                    span $ {}
                      :inner-text $ str selected-ns |/ selected-def
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op $ -> Unit
                          -> Unit
                        .show plugin-entries d!
                      :class-name style-def-entry
                    .render plugin-entries
                  comp-entry-deps selected-ns selected-def deps-dict pkg $ []
          :schema $ quote $ Fn app.client-updater/States String (Map Tag app.schema/WireValue) (Map String app.schema/WireValue)
            Map app.schema/DependencyKey $ Set app.schema/DependencyKey
            Map Tag app.schema/WireValue
            -> respo.schema/Component
            :features :io :state
            :open :decode
        'comp-entry-deps $ %{} 'CodeEntry
          :code $ quote $ defn comp-entry-deps (that-ns that-def deps-dict pkg footprints)
            let
                entry $ app.schema/DependencyKey :def that-ns that-def
                this-deps $
                  get deps-dict entry
                  , .unwrap-or $ #{}
                internal-deps $ -> this-deps (&set:to-list)
                  filter $ fn (item)
                    match item
                      (:reference child-ns child-def)
                        starts-with? child-ns $ str pkg |.
                      _ false
                root? $ empty? footprints
                show-ns? $ and (not root?)
                  match (last footprints)
                    (:none) false
                    (:some parent)
                      match parent
                        (:def namespace _name) (not= that-ns namespace)
                        (:reference namespace _name) (not= that-ns namespace)
                has-children? $ not $ empty? internal-deps
              div
                {} $ :class-name $ str-spaced css/row-middle style-entry
                if (not root?)
                  Some $ div
                    {} $ :class-name $ str-spaced style-def-ns
                      if (and show-ns? has-children?) css/column |
                    span $ {}
                      :class-name $ str-spaced css/font-code! style-def
                      :id $ gen-def-id that-ns that-def
                      :inner-text that-def
                      :on-click $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        d! $ app.schema/DispatchOp :writer/edit $ app.schema/BookmarkTarget :def that-ns that-def
                        , &unit
                    if show-ns?
                      Some $ <> that-ns $ str-spaced style-ns (if has-children? | style-ns-pad)
                      , None
                  , None
                if (includes? footprints entry)
                  div ({})
                    <> |Recur $ str-spaced css/font-fancy style-recur
                  if has-children?
                    Some $ keyed->
                      {} $ :class-name style-deps-area
                      .map internal-deps $ fn (item)
                        fn-type $ Fn app.schema/DependencyKey $ -> respo.schema/ChildPair
                        match item
                          (:reference child-ns child-def)
                            keyed-component (str item)
                              memo-comp-by (str child-ns |/ child-def) comp-entry-deps child-ns child-def deps-dict pkg $ conj footprints entry
                          (:def _namespace _name)
                            keyed-element (str item)
                              div ({})
                                <> $ str "|Unknown data: " item
                    , None
          :schema $ quote $ Fn String String
            Map app.schema/DependencyKey $ Set app.schema/DependencyKey
            , String (List app.schema/DependencyKey) (-> respo.schema/Element) (:features :state)
        'distinct-entry-configs $ %{} 'CodeEntry
          :code $ quote $ defn distinct-entry-configs (entries)
            reduce (&map:vals entries)
              assert-type ([]) (List app.schema/WireValue)
              fn (seen value)
                fn-type $ Fn (List app.schema/WireValue) app.schema/WireValue $ -> (List app.schema/WireValue)
                if
                  any? seen $ fn (previous) (&= previous value)
                  , seen $ conj seen value
          :schema $ quote $ Fn (Map String app.schema/WireValue)
            -> $ List app.schema/WireValue
            :open :decode
          :tests $ []
            %{} 'TestEntry (:name |deduplicates-complete-config)
              :code $ quote $ let
                  a $ {} (:init-fn |a) (:mode :js)
                  b $ {} (:init-fn |a) (:mode :eval)
                  items $ distinct-entry-configs $ {} (|first a) (|second a) (|third b)
                assert= 2 $ count items
            %{} 'TestEntry (:name |preserves-open-config-values)
              :code $ quote $ let
                  a $ {} (:init-fn |demo/main)
                    :extra $ :: :entry 1
                    :quoted $ quote $ + 1 2
                  b $ {} (:init-fn |demo/main)
                    :extra $ :: :entry 2
                    :quoted $ quote $ + 1 2
                  items $ distinct-entry-configs $ {} (|first a) (|duplicate a) (|different b)
                assert= 2 $ count items
                assert= true $ any? items $ fn (item) (&= item a)
                assert= true $ any? items $ fn (item) (&= item b)
              :tags $ #{} :unit
        'effect-navigate $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-navigate (bookmark) (action el at?)
            if (= action :mount)
              match (app.bookmark/read-optional-bookmark bookmark)
                (:some selected)
                  match selected
                    (:def the-ns the-def _coord)
                      match
                        try-js $ let
                            id $ str |# $ gen-def-id the-ns the-def
                            host-el $ browser/element-host el
                            target-opt $ browser/element-query-selector host-el id
                          match target-opt
                            (:some target)
                              do (browser/element-scroll-into-view! target) (browser/element-set-style! target |opacity |1)
                                browser/element-set-style! target |backgroundColor $ hsl 0 0 100 0.4
                                browser/element-set-style! target |padding "|0px 8px"
                                browser/set-timeout!
                                  fn ()
                                    browser/element-set-style! target |backgroundColor $ hsl 0 0 100 0
                                    browser/element-set-style! target |transitionDuration |1000ms
                                  , 100
                                , &unit
                            (:none)
                              do (js/console.warn "|found no target for:" id) &unit
                        (:ok _) &unit
                        (:err error)
                          do (js/console.error error) &unit
                    (:ns _ns _coord) &unit
                (:none) &unit
              , &unit
          :schema $ quote $ Fn (Option app.bookmark/%bookmark) (-> respo.schema/Effect) (:features :js-ffi)
        'gen-def-id $ %{} 'CodeEntry
          :code $ quote $ defn gen-def-id (that-ns that-def)
            -> (str |def__ that-ns |__ that-def) (&str:replace |. |_DOT_) (&str:replace |! |_EXP_) (&str:replace |# |_SHA_) (&str:replace |* |_STAR_) (&str:replace |? |_QUE_) (&str:replace |% |_PCT_)
          :schema $ quote $ Fn String String (-> String)
        'style-def $ %{} 'CodeEntry
          :code $ quote $ defstyle style-def
            {} $ |& $ {} (:white-space :pre)
              :color $ hsl 0 0 100
              :cursor :pointer
              :line-height |20px
              ; :transition-duration |400ms
              ; :transition-property |background-color
              :border-radius |8px
          :schema $ quote String
        'style-def-entry $ %{} 'CodeEntry
          :code $ quote $ defstyle style-def-entry
            {}
              |& $ {} (:cursor :pointer)
                :color $ hsl 0 0 80
              |&:hover $ {} $ :color (hsl 0 0 100)
          :schema $ quote String
        'style-def-ns $ %{} 'CodeEntry
          :code $ quote $ defstyle style-def-ns
            {}
              |& $ {} (:top 0) (:position :sticky) (:opacity 0.6) (:margin-right |12px)
              |&:hover $ {} $ :opacity 1
          :schema $ quote String
        'style-deps-area $ %{} 'CodeEntry
          :code $ quote $ defstyle style-deps-area
            {}
              |& $ {} (:max-height |96vh) (:overflow :auto)
                :border-color $ hsl 0 0 100 0.3
                :border-style :solid
                :border-width "|1px 0 0px 1px"
                :border-radius |16px
                :padding "|4px 0px 4px 0"
                :transition |300ms
                :transition-property |border-color
              |&:hover $ {} $ :border-color (hsl 0 0 100 0.5)
          :schema $ quote String
        'style-entry $ %{} 'CodeEntry
          :code $ quote $ defstyle style-entry
            {} $ |& $ {}
              ; :border-left $ str "|1px solid " $ hsl 0 0 90 0.4
              :padding-left |8px
              :margin-left |8px
              :border-radius |8px
              ; :box-shadow "|0 0 2px #888"
          :schema $ quote String
        'style-ns $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ns
            {} $ |& $ {} (:font-size 12) (:vertical-align :middle) (; :margin-left 8) (:white-space :nowrap)
              :color $ hsl 0 0 50
              :line-height |12px
              :margin-bottom 4
          :schema $ quote String
        'style-ns-pad $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ns-pad
            {} $ |& $ {} (:margin-left 8)
          :schema $ quote String
        'style-recur $ %{} 'CodeEntry
          :code $ quote $ defstyle style-recur
            {} $ |& $ {}
              :color $ hsl 0 0 60
              :border-radius |8px
              :background-color $ hsl 300 10 100 0.2
              :margin "|2px 8px"
              :padding "|0 8px"
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.graph $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> div span create-element keyed-> keyed-component keyed-element defeffect memo-comp-by
          respo.css :refer $ defstyle
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.config :refer $ dev?
          respo-alerts.core :refer $ use-alert use-prompt use-confirm use-modal-menu
          app.schema :as app-schema
          js-ffi.browser :as browser
    'app.comp.header $ %{} 'FileEntry
      :defs $ {}
        'comp-header $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-header (states router-name logged-in? stats)
            let
                broadcast-plugin $ use-prompt (>> states :broadcast)
                  {} $ :text "|Message to broadcast"
              div
                {} $ :class-name $ str-spaced css/row-center css/font-fancy style-header
                div
                  {} $ :class-name css/row-center
                  render-entry |Files :files router-name $ fn (e d!)
                    d! $ app.updater.router/route-op $ app.updater.router/Route :files
                  render-entry |Graph :graph router-name $ fn (e d!)
                    d! $ app.updater.router/route-op $ app.updater.router/Route :graph
                  render-entry |Editor :editor router-name $ fn (e d!)
                    d! $ app.updater.router/route-op $ app.updater.router/Route :editor
                  render-entry |Search :search router-name $ fn (e d!)
                    d! $ app.updater.router/route-op $ app.updater.router/Route :search
                    focus-search!
                  render-entry |Configs :configs router-name $ fn (e d!)
                    d! $ app.updater.router/route-op $ app.updater.router/Route :configs
                  a
                    {}
                      :href |https://github.com/Cirru/calcit-editor/wiki/Keyboard-Shortcuts
                      :target |_blank
                      :class-name css-entry
                    <> |Shortcuts style-link
                    <> "|↗" css/font-code
                div
                  {} $ :class-name css/row-middle
                  comp-icon :radio
                    {} (:font-size 18)
                      :color $ hsl 200 80 70 0.6
                      :cursor :pointer
                    fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show broadcast-plugin d! $ fn (result)
                        fn-type $ Fn String $ -> Unit
                        d! $ app.schema/DispatchOp :notify/broadcast result
                  respo.comp.space/space-x 12
                  render-entry
                    if logged-in?
                      str |Profile: $ match (get stats :members-count)
                        (:some v) (app.schema/wire->str v)
                        (:none) |0
                      , |Guest
                    , :profile router-name $ fn (e d!)
                      d! $ app.updater.router/route-op $ app.updater.router/Route :profile
                .ui broadcast-plugin
          :schema $ quote $ Fn app.client-updater/States Tag Bool (Map Tag app.schema/WireValue) (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'css-entry $ %{} 'CodeEntry
          :code $ quote $ defstyle css-entry
            {}
              |$0 $ {} (:cursor :pointer) (:padding "|0 12px")
                :color $ hsl 0 0 100 0.6
                :text-decoration :none
                :vertical-align :middle
              |&:hover $ {} $ :color (hsl 0 0 100 0.7)
              |&:active $ {} $ :transform "|scale(1.02)"
          :schema $ quote String
        'render-entry $ %{} 'CodeEntry
          :code $ quote $ defn render-entry (page-name this-page router-name on-click)
            div
              {} (:class-name css-entry) (:on-click on-click)
                :style $ if (= this-page router-name) style-highlight $ {}
              <> page-name
          :schema $ quote $ Fn String Tag Tag app.client-updater/EventHandler (-> respo.schema/Element)
        'style-header $ %{} 'CodeEntry
          :code $ quote $ defstyle style-header
            {}
              |$0 $ {} (:height 30) (:justify-content :space-between) (:padding "|0 16px") (:font-size 15) (:line-height |18px) (:color :white) (:font-weight 300) (:position :fixed) (:top 0) (:right 0) (:z-index 100) (:transition-duration |240ms) (; :opacity 0.1)
                :background-color $ hsl 0 0 0 0.2
                :border-bottom $ str "|1px solid " $ hsl 0 0 100 0.2
              "|$0 > *" $ {} (:opacity 0.5) (:transition-duration |240ms)
              |$0:hover $ {} $ :opacity 1
              "|$0:hover > *" $ {} $ :opacity 1
          :schema $ quote String
        'style-highlight $ %{} 'CodeEntry
          :code $ quote $ def style-highlight
            {} $ :color $ hsl 0 0 100
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-link $ %{} 'CodeEntry
          :code $ quote $ def style-link
            {} (:font-size 14) (:font-weight 100)
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.header $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.css :refer $ defstyle
          respo.core :refer $ defcomp >> <> span div a
          respo.comp.space :refer $ space-x space-y
          app.util.dom :refer $ focus-search!
          feather.core :refer $ comp-icon
          respo-alerts.core :refer $ use-prompt
          app.schema :as app-schema
    'app.comp.leaf $ %{} 'FileEntry
      :defs $ {}
        'LeafState $ %{} 'CodeEntry
          :code $ quote $ def LeafState
            defstruct :LeafState (:text String) (:at Number)
          :schema $ quote StructDef
        'comp-leaf $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-leaf
            states leaf focus coord by-other? first? readonly? picker-mode? theme
            let
                cursor $ respo.core/state-cursor states
                state $ respo.core/pick-state states 'app.comp.leaf/LeafState initial-state
                text $ if
                  > (:at state) (:at leaf)
                  :text state
                  :text leaf
                focused? $ = focus coord
              textarea $ {} (:value text) (:spellcheck false)
                :class-name $ str-spaced |comp-leaf (base-style-leaf theme) (if focused? |cirru-focused |)
                :read-only readonly?
                :style $ decide-leaf-theme text focused? first? by-other? theme
                :on $ if readonly?
                  {} $ :click $ on-focus leaf coord picker-mode?
                  {}
                    :click $ on-focus leaf coord picker-mode?
                    :keydown $ on-keydown state leaf coord picker-mode?
                    :input $ on-input state coord cursor
          :schema $ quote $ Fn app.client-updater/States app.schema/CirruLeafShape (List String) (List String) Bool Bool Bool Bool Tag (-> respo.schema/Component) (:features :io :state)
        'initial-state $ %{} 'CodeEntry
          :code $ quote $ def initial-state (LeafState :text | :at 0)
          :schema $ quote LeafState
        'on-focus $ %{} 'CodeEntry
          :code $ quote $ defn on-focus (leaf coord picker-mode?)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              if picker-mode?
                do
                  app.util.dom/prevent-default! $ :event e
                  d! $ app.schema/DispatchOp :writer/pick-node $ tree->cirru leaf
                d! $ app.schema/DispatchOp :writer/focus coord
          :schema $ quote $ Fn app.schema/CirruLeafShape (List String) Bool (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'on-input $ %{} 'CodeEntry
          :code $ quote $ defn on-input (state coord cursor)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              let
                  now $ util/now!
                  text $ decode-map-as (:value e) 'String
                d! $ app.schema/DispatchOp :ir/update-leaf $ {} (:text text) (:at now)
                app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                  -> state (assoc :text text) (assoc :at now)
              , &unit
          :schema $ quote $ Fn LeafState (List String) (List respo.schema/CoordKey) (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'on-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-keydown (state leaf coord picker-mode?)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              let
                  event $ js-ffi.browser/keyboard-event-host $ :original-event e
                  code $ .unwrap-or
                    js-nullish->option $ :key-code e
                    , 0
                  shift? $ .unwrap-or
                    js-nullish->option $ :shift? e
                    , false
                  meta? $ or
                    .unwrap-or
                      js-nullish->option $ :meta? e
                      , false
                    .unwrap-or
                      js-nullish->option $ :ctrl? e
                      , false
                  alt? $ .unwrap-or
                    js-nullish->option $ :alt? e
                    , false
                  selection $ js-ffi.browser/text-selection $ js-ffi.browser/text-selection-host (.-target event)
                  selection-start $ .unwrap-or (:start selection) 0
                  selection-end $ .unwrap-or (:end selection) 0
                  selected? $ not= selection-start selection-end
                  text $ if
                    > (:at state) (:at leaf)
                    :text state
                    :text leaf
                  text-length $ :text-length selection
                cond
                    = code keycode/backspace
                    if
                      and $ = | text
                      d! $ app.schema/DispatchOp :ir/delete-node None
                  (and (= code keycode/space) (not shift?))
                    do
                      d! $ app.schema/DispatchOp :ir/leaf-after None
                      .prevent-default! event
                  (= code keycode/enter)
                    do
                      d! $ if shift? (app.schema/DispatchOp :ir/leaf-before None) (app.schema/DispatchOp :ir/leaf-after None)
                      .prevent-default! event
                  (= code keycode/tab)
                    do
                      d! $ if shift? (app.schema/DispatchOp :ir/unindent-leaf) (app.schema/DispatchOp :ir/indent)
                      .prevent-default! event
                  (= code keycode/up)
                    do
                      if
                        not $ empty? coord
                        d! $ app.schema/DispatchOp :writer/go-up
                      .prevent-default! event
                  (and meta? alt? (= code keycode/left))
                    do
                      d! $ app.schema/DispatchOp :ir/swap-left
                      .prevent-default! event
                  (and (not selected?) (= code keycode/left))
                    if (= 0 selection-start)
                      do
                        d! $ app.schema/DispatchOp :writer/go-left
                        .prevent-default! event
                  (and meta? (= code keycode/b))
                    d! $ app.schema/DispatchOp :analyze/peek-def $ :text leaf
                  (and (not selected?) (= code keycode/right))
                    if (= text-length selection-end)
                      do
                        d! $ app.schema/DispatchOp :writer/go-right
                        .prevent-default! event
                  (and meta? (= code keycode/c) (= selection-start selection-end))
                    do-copy-logics! d! (:text leaf) |Copied!
                  (and meta? shift? (= code keycode/v))
                    do (on-paste! d!) (.prevent-default! event)
                  (and meta? (= code keycode/d))
                    do (.prevent-default! event)
                      if
                        -> ([] "|\"" || "|#\"")
                          any? $ fn (x)
                            starts-with? (:text leaf) x
                        do
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :manual-state/draft-box
                          js/setTimeout $ fn () $ match (js-ffi.browser/query-selector |.el-draft-box)
                            (:some el) (js-ffi.browser/element-focus! el)
                            (:none) &unit
                        d! $ app.schema/DispatchOp :analyze/goto-def $ {}
                          :text $ :text leaf
                          :forced? shift?
                  (and meta? (= code keycode/slash) (not shift?))
                    js/window.open $ str |https://apis.calcit-lang.org/?q= $ js/encodeURIComponent
                      last $ split (:text leaf) |/
                  (and picker-mode? (= code keycode/escape))
                    d! $ app.schema/DispatchOp :writer/picker-mode
                  (and meta? alt? (= code keycode/num-4))
                    d! $ app.schema/DispatchOp :ir/fold-to-end
                  true $ do (; println "|Keydown leaf" code) (on-window-keydown event d!)
              , &unit
          :schema $ quote $ Fn LeafState app.schema/CirruLeafShape (List String) Bool (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.leaf $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp <> span div input textarea a
          respo.comp.space :refer $ space-x space-y
          polyfill.core :refer $ text-width*
          app.keycode :as keycode
          app.util :as util
          app.util.shortcuts :refer $ on-window-keydown on-paste!
          app.theme :refer $ decide-leaf-theme base-style-leaf
          app.util :refer $ tree->cirru
          app.util.dom :refer $ do-copy-logics!
          app.schema :as app-schema
    'app.comp.login $ %{} 'FileEntry
      :defs $ {}
        'comp-login $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-login (states)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                state $ match (app.schema/map-field states :data)
                  (:none) initial-state
                  (:some raw)
                    match (app.schema/optional-legacy-value raw)
                      (:none) initial-state
                      (:some present)
                        decode-map-as present $ Map Tag String
              div
                {} (:class-name css/column) (:style style-login)
                div
                  {} $ :class-name css/column
                  div ({})
                    input $ {} (:placeholder |Username)
                      :value $ .unwrap-or (get state :username) |
                      :class-name style/input
                      :on-input $ on-input state cursor :username
                  respo.comp.space/space-y 8
                  div ({})
                    input $ {} (:placeholder |Password)
                      :value $ .unwrap-or (get state :password) |
                      :class-name style/input
                      :on-input $ on-input state cursor :password
                respo.comp.space/space-y 8
                div
                  {} $ :style style-control
                  button $ {} (:inner-text "|Sign up") (:class-name style/button)
                    :on-click $ on-submit
                      .unwrap-or (get state :username) |
                      .unwrap-or (get state :password) |
                      , true
                  respo.comp.space/space-x 8
                  button $ {} (:inner-text "|Log in") (:class-name style/button)
                    :on-click $ on-submit
                      .unwrap-or (get state :username) |
                      .unwrap-or (get state :password) |
                      , false
          :schema $ quote $ Fn app.client-updater/States (-> respo.schema/Component) (:features :io :state)
        'initial-state $ %{} 'CodeEntry
          :code $ quote $ def initial-state
            {} (:username |) (:password |)
          :schema $ quote $ Map Tag String
        'on-input $ %{} 'CodeEntry
          :code $ quote $ defn on-input (state cursor k)
            fn (e dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc state k (respo.core/event-value e)
          :schema $ quote $ Fn (Map Tag String) (List respo.schema/CoordKey) Tag (-> app.client-updater/EventHandler) (:features :io :state)
        'on-submit $ %{} 'CodeEntry
          :code $ quote $ defn on-submit (username password signup?)
            fn (e dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              dispatch! $ if signup?
                app.schema/DispatchOp :user/sign-up $ [] username password
                app.schema/DispatchOp :user/log-in $ [] username password
              js/window.localStorage.setItem (:storage-key config/site)
                format-cirru-edn-as ([] username password) (List String)
              , &unit
          :schema $ quote $ Fn String String Bool (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'style-control $ %{} 'CodeEntry
          :code $ quote $ def style-control
            merge ui/flex $ {} $ :text-align :right
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-login $ %{} 'CodeEntry
          :code $ quote $ def style-login
            {} $ :padding 16
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.login $ :require
          respo.core :refer $ defcomp >> <> div input button span
          respo.comp.space :refer $ space-x space-y
          respo.comp.inspect :refer $ comp-inspect
          respo-ui.core :as ui
          respo-ui.css :as css
          app.style :as style
          app.config :as config
          app.schema :as app-schema
    'app.comp.messages $ %{} 'FileEntry
      :defs $ {}
        'DayjsFormatHost $ %{} 'CodeEntry
          :code $ quote $ deftrait DayjsFormatHost
            .format $ Fn app.comp.messages/DayjsFormatHost String $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :format |format
          :schema $ quote Trait
        'comp-messages $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-messages (messages)
            list-> ({})
              -> messages
                drop $ &max 0 $ - (count messages) 3
                map-indexed $ fn (idx msg)
                  fn-type $ Fn Number (Map Tag app.schema/NotificationField)
                    -> $ Tuple String respo.schema/Element
                  let
                      id $ decode-map-as
                        .unwrap-or (get msg :id) |
                        , String
                      text $ decode-map-as
                        .unwrap-or (get msg :text) |
                        , String
                      time $ decode-map-as
                        .unwrap-or (get msg :time) 0
                        , Number
                      formatted $ let
                          dayjs-fn $ js-cast Dayjs $ Fn Number (-> app.comp.messages/DayjsFormatHost)
                          clock $ dayjs-fn time
                        clock .format |mm:ss
                    [] id $ div
                      {} (:class-name css-message)
                        :style $ {}
                          :bottom $ + 8 $ * idx 28
                          :color $ match
                            .unwrap-or (get msg :kind) :info
                            (Tag kind)
                              match kind
                                :error $ hsl 0 80 80
                                :warning $ hsl 60 80 80
                                :info $ hsl 240 80 80
                                _ $ hsl 120 80 80
                            _ $ hsl 120 80 80
                        :on-click $ fn (_event d!)
                          fn-type $ Fn respo.schema/RespoEvent
                            Fn *dispatch-op (-> Unit) (:features :io :state)
                            -> Unit
                            :features :io :state
                          d! $ app.schema/DispatchOp :notify/clear None
                      span $ {}
                        :class-name $ str-spaced css/font-code style-time-short
                        :inner-text formatted
                      space-x 8
                      <> text
          :schema $ quote $ Fn
            List $ Map Tag app.schema/NotificationField
            -> respo.schema/Component
            :features :js-ffi
        'css-message $ %{} 'CodeEntry
          :code $ quote $ defstyle css-message
            {}
              |$0 $ {} (:position :absolute) (:left 8) (:cursor :pointer) (:font-weight 100) (:font-family |Hind) (:padding "|0 8px") (:transition-duration |200ms) (:border-radius |6px) (:z-index 200)
                :background-color $ hsl 0 0 0 0.5
              |$0:hover $ {} $ :transform "|scale(1.03)"
          :schema $ quote String
        'style-time-short $ %{} 'CodeEntry
          :code $ quote $ defstyle style-time-short
            {} $ |& $ {} (:font-size 12) (:opacity 0.7)
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.messages $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp list-> <> span div pre input button a
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          app.client-util :as util
          app.style :as style
          |dayjs :default Dayjs
          app.schema :as app-schema
    'app.comp.modal $ %{} 'FileEntry
      :defs $ {}
        'comp-modal $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-modal (close-modal! inner-tree)
            div
              {}
                :class-name $ str-spaced css/center style-backdrop
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  close-modal! d!
                  , &unit
              div
                {} $ :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  , &unit
                , inner-tree
          :schema $ quote $ Fn
            Fn
              Fn *dispatch-op $ -> Unit
              -> Unit
            , respo.schema/Element (-> respo.schema/Component)
        'style-backdrop $ %{} 'CodeEntry
          :code $ quote $ defstyle style-backdrop
            {} $ |& $ {} (:position :fixed) (:width |100%) (:height |100%) (:top 0) (:left 0)
              :background-color $ hsl 0 0 0 0.6
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.modal $ :require
          respo.css :refer $ defstyle
          respo-ui.css :as css
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp >> <> span div pre input button a
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
    'app.comp.page-editor $ %{} 'FileEntry
      :defs $ {}
        'BookmarkElementHost $ %{} 'CodeEntry
          :code $ quote $ deftrait BookmarkElementHost
            .query-selector $ Fn app.comp.page-editor/BookmarkElementHost String $ -> (JsNullish app.comp.page-editor/BookmarkElementHost)
            .scroll-into-view-if-needed $ Fn app.comp.page-editor/BookmarkElementHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:query-selector |querySelector) (:scroll-into-view-if-needed |scrollIntoViewIfNeeded)
          :schema $ quote Trait
        'BookmarkQueryHost $ %{} 'CodeEntry
          :code $ quote $ deftrait BookmarkQueryHost
            .query-selector $ Fn app.comp.page-editor/BookmarkQueryHost String $ -> (JsNullish app.comp.page-editor/BookmarkElementHost)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :query-selector |querySelector
          :schema $ quote Trait
        'comp-doc $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-doc (states entry bookmark)
            let
                ns? $ match bookmark
                  (:ns _namespace _focus) true
                  (:def _namespace _name _focus) false
                doc $ :doc entry
                no-doc? $ blank? doc
                plugin $ use-prompt (>> states :doc)
                  {}
                    :text $ if ns? "|Namespace doc:" "|Function doc:"
                    :initial doc
                    :placeholder "|...some docs..."
                    :input-style $ {} (:height 600) (:resize :vertical) (:font-family ui/font-code) (:font-size 13)
                    :class-name css/font-code!
                    :multiline? true
              div
                {} $ :style $ {} (:margin-left 32)
                div
                  {}
                    :class-name $ str-spaced style-doc $ if no-doc? style-doc-empty |
                    :on-click $ fn (_event dispatch!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show plugin dispatch! $ fn (doc-text)
                        fn-type $ Fn String $ -> Unit
                        dispatch! $ app.schema/DispatchOp :writer/doc-set
                          match bookmark
                            (:def namespace name _focus) (app.schema/BookmarkTarget :def namespace name)
                            (:ns namespace _focus) (app.schema/BookmarkTarget :ns namespace)
                          , doc-text
                        , &unit
                      , &unit
                  if no-doc? (<> "|no doc")
                    div ({})
                      comp-md-block doc $ {}
                .ui plugin
          :schema $ quote $ Fn app.client-updater/States app.schema/CodeEntry app.bookmark/%bookmark (-> respo.schema/Component) (:features :io :state)
        'comp-local-link $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-local-link (ns-name def-name)
            span
              {}
                :class-name $ str-spaced css/link-slight css/font-code style-local-link
                :on-click $ fn (e d!)
                  fn-type $ Fn respo.schema/RespoEvent
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                    :features :io :state
                  d! $ app.schema/DispatchOp :writer/edit $ app.schema/BookmarkTarget :def ns-name def-name
                  , &unit
              <> def-name
          :schema $ quote $ Fn String String (-> respo.schema/Component)
        'comp-page-editor $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-page-editor (states stack router-data pointer picker-mode? theme)
            if (empty? stack)
              div
                {} $ :class-name css-page-editor
                div
                  {} $ :class-name css-stack
                  <> |Empty style-nothing
                div
                  {} $ :style $ {} (:padding "|12px 0")
                  <> "|Nothing to edit" style-nothing
              match
                app.schema/read-optional-code-entry $ .unwrap-or (get router-data :expr) None
                (:some entry)
                  div ({})
                    match (nth stack pointer)
                      (:some bookmark)
                        div ({})
                          comp-selected-editor states stack router-data pointer picker-mode? theme entry bookmark
                      (:none)
                        div ({}) (<> "|The selected bookmark no longer exists." style-nothing)
                (:none)
                  div ({})
                    div
                      {} $ :class-name css-page-editor
                      comp-stack stack pointer
                      div
                        {} $ :style $ {} (:padding "|12px 0")
                        <> "|The selected source entry no longer exists." style-nothing
          :schema $ quote $ Fn app.client-updater/States (List app.bookmark/%bookmark) (Map Tag app.schema/WireValue) Number Bool (Option Tag) (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'comp-selected-editor $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-selected-editor (states stack router-data pointer picker-mode? theme expr-entry bookmark)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                state $ read-editor-state $ .unwrap-or (app.schema/map-field states :data) initial-state
                expr $ match
                  app.schema/read-node $ :code expr-entry
                  (app.schema/CirruExprShape root) root
                  (app.schema/CirruLeafShape _leaf) (raise |Expected-root-code-expression)
                focus $ decode-map-as
                  .unwrap-or (get router-data :focus) ([])
                  List String
                readonly? false
                close-draft-box! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op (-> Unit) (:features :io :state)
                    -> Unit
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc state :draft-box? false
                  , &unit
                close-abstract! $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc state :abstract? false
                  , &unit
                plugin-gen-code-box $ use-gen-code-box (>> states :gen-code-plugin) expr focus
              div
                {} $ :class-name css-page-editor
                if (empty? stack)
                  div
                    {} $ :class-name css-stack
                    <> |Empty style-nothing
                  div ({}) (comp-stack stack pointer)
                if (empty? stack)
                  div
                    {} $ :style $ {} (:padding "|12px 0")
                    <> "|Nothing to edit" style-nothing
                  div
                    {} $ :class-name css-editor
                    let
                        others $ ->
                          decode-map-as
                            .unwrap-or (get router-data :others) ({})
                            Map String $ Map Tag app.schema/WireValue
                          , distinct-values $ map
                            fn (info)
                              fn-type $ Fn (Map Tag app.schema/WireValue)
                                -> $ List String
                              decode-map-as
                                .unwrap-or (get info :focus) ([])
                                List String
                      div
                        {} $ :class-name css-area
                        div ({})
                          div
                            {} $ :class-name $ str-spaced css/row-parted
                            comp-doc (>> states :doc) expr-entry bookmark
                          comp-expr
                            >> states $ bookmark-full-str bookmark
                            assert-type expr 'app.schema/CirruExprShape
                            , focus ([]) others false :inline readonly? picker-mode? (.unwrap-or theme :star-trail) 0
                        div
                          {}
                            :class-name $ str-spaced css/row-parted
                            :style $ {} $ :margin-top 66
                          span $ {}
                          comp-usages $ match (get router-data :usages)
                            (:none) None
                            (:some raw)
                              match (app.schema/optional-legacy-value raw)
                                (:none) None
                                (:some _present)
                                  Some $ app.schema/read-dependency-set raw
                        if-let
                          locals $ match (get router-data :preview-locals)
                            (:none) None
                            (:some raw) (read-preview-locals raw)
                          list->
                            {}
                              :class-name $ str-spaced css/row css/gap8
                              :style $ {} (:margin "|32px 48px") (:flex-wrap :wrap)
                            -> locals &set:to-list (sort &compare)
                              map $ fn (def-name)
                                [] def-name $ comp-local-link
                                  match bookmark
                                    (:ns ns' _f) ns'
                                    (:def ns' _def _f) ns'
                                  , def-name
                          div $ {}
                    let
                        peek-def $ app.schema/read-optional-code-entry $ .unwrap-or (get router-data :peek-def) None
                      match peek-def
                        (:some entry)
                          div ({}) (comp-peek-def entry)
                        (:none)
                          div ({})
                            span $ {}
                    comp-status-bar cursor state states router-data bookmark theme $ fn (d!)
                      fn-type $ Fn
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      reset-gen-code-box! plugin-gen-code-box d!
                      open-gen-code-box! plugin-gen-code-box d!
                      , &unit
                    if
                      .unwrap-or (get state :draft-box?) false
                      div ({})
                        comp-draft-box (>> states :draft-box) expr focus close-draft-box!
                      span $ {}
                    render-gen-code-box plugin-gen-code-box
                    if
                      .unwrap-or (get state :abstract?) false
                      div ({})
                        comp-abstract (>> states :abstract) close-abstract!
                      span $ {}
                    ; comp-inspect |Expr router-data style/inspector
                respo.core/show picker-mode? $ comp-picker-notice
                  decode-map-as
                    .unwrap-or (get router-data :picker-choices) ({})
                    Map Tag app.schema/WireValue
                  app.schema/node-at-path (app.schema/read-node expr)
                    decode-map-as focus $ List String
          :schema $ quote $ Fn app.client-updater/States (List app.bookmark/%bookmark) (Map Tag app.schema/WireValue) Number Bool (Option Tag) app.schema/CodeEntry app.bookmark/%bookmark (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'comp-stack $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-stack (stack pointer)
            [] (effect-focus-bookmark pointer)
              respo.core/data-list->
                {} $ :class-name css-stack
                -> stack $ map-indexed $ fn (idx bookmark)
                  fn-type $ Fn Number app.bookmark/%bookmark $ -> (Tuple Number respo.schema/Component)
                  [] idx $ comp-bookmark bookmark idx $ = idx pointer
          :schema $ quote $ Fn (List app.bookmark/%bookmark) Number (-> respo.schema/Component) (:features :io :state)
        'comp-status-bar $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-status-bar (cursor state states router-data bookmark theme open-gen-code-box)
            let
                old-name $ match bookmark
                  (:def ns' def' f) (str ns' |/ def')
                  (:ns ns' f) (str ns')
                confirm-delete-plugin $ use-confirm (>> states :delete)
                  {} $ :text $ str "|Confirm deleting current path: "
                    match bookmark
                      (:def ns' def' f) (str ns' |/ def')
                      (:ns ns' f) (str "|ns: " ns')
                confirm-reset-plugin $ use-confirm (>> states :reset)
                  {} $ :text "|Confirm reset changes to this expr?"
                rename-plugin $ use-prompt (>> states :rename)
                  {}
                    :text $ str "|Renaming: " old-name
                    :initial old-name
                add-plugin $ use-prompt (>> states :add)
                  {}
                    :text $ str "|Add function name:"
                    :initial |
                replace-plugin $ use-replace-name-modal (>> states :replace)
                  fn (from to d!)
                    fn-type $ Fn String String
                      Fn *dispatch-op $ -> Unit
                      -> Unit
                    d! $ app.schema/DispatchOp :ir/expr-replace $ {} (:bookmark bookmark) (:from from) (:to to)
                others $ decode-map-as
                  .unwrap-or (get router-data :others) ({})
                  Map String $ Map Tag app.schema/WireValue
                watchers $ decode-map-as
                  .unwrap-or (get router-data :watchers) ({})
                  Map String $ Map Tag app.schema/WireValue
              div
                {} $ :class-name $ str-spaced css/row css/gap8 css-status-bar
                div
                  {} $ :class-name $ str-spaced css/row css/gap8
                  span $ {} (:inner-text |Add)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show add-plugin d! $ fn (result)
                        fn-type $ Fn String $ -> Unit
                        let
                            text $ trim result
                            namespace $ app.bookmark/get-namespace bookmark
                          when-not (blank? text)
                            d! $ app.schema/DispatchOp :ir/add-def $ [] namespace text
                            d! $ app.schema/DispatchOp :writer/edit $ app.schema/BookmarkTarget :def namespace text
                          , &unit
                        , &unit
                      , &unit
                  if
                    match
                      try-decode-map-as
                        .unwrap-or (get router-data :changed) :unknown
                        , Tag
                      (:ok status) (= :same status)
                      (:err _) false
                    <>
                      match (get router-data :changed)
                        (:none) |
                        (:some value) (app.schema/wire->str value)
                      {} (:font-family ui/font-fancy) (:margin "|0 8px")
                        :color $ hsl 260 60 70
                    span $ {}
                      :class-name $ str-spaced css/font-fancy style-link
                      :inner-text |Reset
                      :on-click $ fn (_event d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op $ -> Unit
                          -> Unit
                        .show confirm-reset-plugin d! $ fn ()
                          fn-type $ Fn $ -> Unit
                          on-reset-expr bookmark d!
                          , &unit
                        , &unit
                  span $ {} (:inner-text |Picker-mode)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      d! $ app.schema/DispatchOp :writer/picker-mode
                      , &unit
                  span $ {} (:inner-text |Delete)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show confirm-delete-plugin d! $ fn ()
                        fn-type $ Fn $ -> Unit
                        d! $ app.schema/DispatchOp :ir/delete-entry bookmark
                        , &unit
                      , &unit
                  span $ {} (:inner-text |Rename)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .show rename-plugin d! $ fn (result)
                        fn-type $ Fn String $ -> Unit
                        on-rename-def result bookmark d!
                        , &unit
                      , &unit
                  span $ {} (:inner-text |Replace)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      show-replace-plugin! replace-plugin d!
                      , &unit
                  span $ {} (:inner-text |Draft-box)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ on-draft-box state cursor
                  span $ {} (:inner-text |Gen-code)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ fn (_event d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      open-gen-code-box d!
                      , &unit
                  span $ {} (:inner-text |Exporting)
                    :class-name $ str-spaced css/font-fancy style-link
                    :on-click $ on-path-gen! bookmark
                div
                  {} $ :class-name css/row
                  comp-theme-menu (>> states :theme) theme
                div
                  {} $ :class-name $ str-spaced css/row-middle css/gap8
                  <>
                    str "|Writers(" (count others) "|)"
                    , style-hint
                  list->
                    {} $ :style style-watchers
                    map (&map:to-list others)
                      fn (entry)
                        fn-type $ Fn
                          Tuple String $ Map Tag app.schema/WireValue
                          -> $ Tuple String respo.schema/Element
                        let[] (sid member) entry $ [] sid $ <>
                          .unwrap-or
                            app.schema/read-optional-text $ get member :nickname
                            , |
                          , style-watcher
                  <>
                    str "|Watchers(" (count watchers) "|)"
                    , style-hint
                  list->
                    {} $ :style style-watchers
                    map (&map:to-list watchers)
                      fn (entry)
                        fn-type $ Fn
                          Tuple String $ Map Tag app.schema/WireValue
                          -> $ Tuple String respo.schema/Element
                        let[] (sid member) entry $ [] sid $ <>
                          .unwrap-or
                            app.schema/read-optional-text $ get member :nickname
                            , |
                          , style-watcher
                .ui confirm-delete-plugin
                .ui confirm-reset-plugin
                .ui rename-plugin
                .ui add-plugin
                render-replace-plugin replace-plugin
          :schema $ quote $ Fn (List respo.schema/CoordKey) (Map Tag Bool) app.client-updater/States (Map Tag app.schema/WireValue) app.bookmark/%bookmark (Option Tag)
            Fn
              Fn *dispatch-op $ -> Unit
              -> Unit
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-usages $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-usages (usages)
            match usages
              (:none)
                span $ {} (:class-name style-placeholder) (:inner-text |orphin)
              (:some entries)
                keyed->
                  {} $ :class-name $ str-spaced css/row style-usages
                  map (&set:to-list entries)
                    fn (usage)
                      fn-type $ Fn app.schema/DependencyKey $ -> respo.schema/ChildPair
                      match usage
                        (:def namespace name)
                          keyed-element (str namespace |/ name)
                            div
                              {}
                                :class-name $ str-spaced css/column style-usage
                                :on-click $ fn (_event d!)
                                  fn-type $ Fn respo.schema/RespoEvent
                                    Fn *dispatch-op $ -> Unit
                                    -> Unit
                                  d! $ app.schema/DispatchOp :writer/select $ app.schema/BookmarkTarget :def namespace name
                              span $ {} (:class-name style-usage-def) (:inner-text name)
                              span $ {} (:class-name style-tiny) (:inner-text namespace)
                        (:reference _namespace _name) (raise "|Expected a dependency usage definition")
          :schema $ quote $ Fn
            Option $ Set app.schema/DependencyKey
            -> respo.schema/Component
        'css-area $ %{} 'CodeEntry
          :code $ quote $ defstyle css-area
            {} $ |$0 $ {} (:position :fixed) (:right 0) (:left 100) (:bottom 0) (:top 0) (:overflow :auto) (:padding-bottom |60vh) (:padding-top 120) (:flex 1) (:padding-right 8)
              :background-color $ hsl 0 0 0 0.4
          :schema $ quote String
        'css-editor $ %{} 'CodeEntry
          :code $ quote $ defstyle css-editor
            {} $ |$0 $ ui/merge-styles (ui/merge-styles ui/flex ui/column)
              {} (:position |absolute) (:left |100px)
          :schema $ quote String
        'css-page-editor $ %{} 'CodeEntry
          :code $ quote $ defstyle css-page-editor
            {} $ |$0 $ ui/merge-styles (ui/merge-styles ui/row ui/flex)
              {} $ :z-index 80
          :schema $ quote String
        'css-stack $ %{} 'CodeEntry
          :code $ quote $ defstyle css-stack
            {}
              |$0 $ {} (:overflow :auto) (:padding "|48px 0 80px 0") (:opacity 0.8) (:position :relative) (:box-shadow "|0 0 4px black")
                :background-color $ hsl 0 0 0 0.6
              |$0:hover $ {} (:opacity 1) (:z-index 100)
          :schema $ quote String
        'css-status-bar $ %{} 'CodeEntry
          :code $ quote $ defstyle css-status-bar
            {}
              |$0 $ ui/merge-styles ui/row $ {} (:justify-content |space-between) (:padding "|0 8px") (:position |fixed) (:bottom |0px) (:right |0px) (:opacity |0.4) (:transition-duration |240ms) (:transition-property |opacity)
                :background-color $ hsl 0 0 0 0.5
              |$0:hover $ {} $ :opacity 1
          :schema $ quote String
        'effect-focus-bookmark $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-focus-bookmark (pointer) (action el at?)
            if (= action :update)
              let
                  host-el $ js-cast el 'app.comp.page-editor/BookmarkQueryHost
                  target-opt $ js-nullish->option $ .query-selector host-el |.selected-bookmark
                match target-opt
                  (:some target) (.scroll-into-view-if-needed target)
                  (:none) &unit
          :schema $ quote $ Fn Number (-> respo.schema/Effect) (:features :js-ffi)
        'initial-state $ %{} 'CodeEntry
          :code $ quote $ def initial-state
            {} $ :draft-box? false
          :schema $ quote $ Map Tag Bool
        'on-draft-box $ %{} 'CodeEntry
          :code $ quote $ defn on-draft-box (state cursor)
            fn (_event dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc state :draft-box?
                not $ .unwrap-or (get state :draft-box?) false
              js-ffi.browser/set-timeout!
                fn () $ match (js-ffi.browser/query-selector |.el-draft-box)
                  (:some element) (js-ffi.browser/element-focus! element)
                  (:none) &unit
                , 0
              , &unit
          :schema $ quote $ Fn (Map Tag Bool) (List respo.schema/CoordKey) (-> app.client-updater/EventHandler) (:features :io :state)
        'on-path-gen! $ %{} 'CodeEntry
          :code $ quote $ defn on-path-gen! (bookmark)
            fn (_event d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
                :features :io :state
              match bookmark
                (:def ns' def' f)
                  let
                      msg $ str "|Copied path of " def'
                      inner $ assert-type
                        [] $ assert-type def' CirruNode
                        , CirruNode
                      code $ [] $ assert-type
                        [] (assert-type ns' CirruNode) (assert-type |:refer CirruNode) inner
                        , CirruNode
                    do-copy-logics! d! (format-cirru code) msg
                (:ns the-ns f)
                  let
                      msg $ str "|Copied path of " the-ns
                      alias $ .unwrap-or
                        last $ split the-ns |.
                        , the-ns
                      code $ [] $ assert-type
                        [] (assert-type the-ns CirruNode) (assert-type |:as CirruNode) (assert-type alias CirruNode)
                        , CirruNode
                    do-copy-logics! d! (format-cirru code) msg
          :schema $ quote $ Fn app.bookmark/%bookmark (-> app.client-updater/EventHandler) (:features :io :state)
        'on-rename-def $ %{} 'CodeEntry
          :code $ quote $ defn on-rename-def (new-name bookmark d!)
            when-not (blank? new-name)
              d! $ app.schema/DispatchOp :ir/rename $ match bookmark
                (:def ns' def' f)
                  let[] (ns-text def-text) (split new-name |/)
                    {} (:kind :def)
                      :ns $ {} (:from ns') (:to ns-text)
                      :extra $ {} (:from def') (:to def-text)
                (:ns ns' f)
                  {} (:kind :ns)
                    :ns $ {} (:from ns') (:to new-name)
            , &unit
          :schema $ quote $ Fn String app.bookmark/%bookmark
            Fn *dispatch-op $ -> Unit
            -> Unit
        'on-reset-expr $ %{} 'CodeEntry
          :code $ quote $ defn on-reset-expr (bookmark d!)
            d! $ app.schema/DispatchOp :ir/reset-at $ match bookmark
              (:ns ns' f) (app.schema/BookmarkTarget :ns ns')
              (:def ns' def' f) (app.schema/BookmarkTarget :def ns' def')
            app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states/clear
          :schema $ quote $ Fn app.bookmark/%bookmark
            Fn *dispatch-op $ -> Unit
            -> Unit
            :features :io :state
        'read-editor-state $ %{} 'CodeEntry
          :code $ quote $ defn read-editor-state (raw)
            match
              try-decode-map-as raw $ Map Tag Bool
              (:ok m) m
              (:err _e) initial-state
          :schema $ quote $ Fn Raw
            -> $ Map Tag Bool
            :generics Raw
          :tests $ [] $ %{} 'TestEntry (:name |legacy-default-and-state)
            :code $ quote $ do
              assert= initial-state $ read-editor-state None
              assert= initial-state $ read-editor-state false
              assert=
                {} $ :draft-box? true
                read-editor-state $ {} $ :draft-box? true
        'read-preview-locals $ %{} 'CodeEntry
          :code $ quote $ defn read-preview-locals (raw)
            match
              try-decode-map-as raw $ Set String
              (:ok s) (Some s)
              (:err _e)
                match
                  try-decode-map-as raw $ Option $ Set String
                  (:ok opt) opt
                  (:err _e2) None
          :schema $ quote $ Fn Raw
            -> $ Option $ Set String
            :generics Raw
        'style-doc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-doc
            {}
              |& $ {}
                :color $ hsl 0 0 100 0.6
                :transition-duration |200ms
                :line-height |20px
              "|& .md-p" $ {} $ :margin-bottom 12
              "|& div>code" $ {} (:font-family ui/font-code) (:border-radius |6px) (:margin "|0 2px") (:padding "|2px 6px") (:font-size 12)
                :border $ str "|1px solid " $ hsl 0 0 98 0.25
              "|& .md-code-block" $ {} (:font-family ui/font-code) (:border-radius |6px) (:margin "|0 0 8px 8px") (:padding "|6px 24px 6px 8px") (:width :fit-content) (:font-size 12)
                :color $ hsl 0 0 50
                :border $ str "|1px solid " $ hsl 0 0 98 0.18
              "|& a[href]" $ {} (:pointer-events :none)
                :color $ hsl 230 80 70
              "|& img" $ {} (:max-height 400) (:max-width 400) (:transform "|scale(1)") (:border-radius |34x)
                :box-shadow $ str "|0 0 3px " $ hsl 0 0 100 0.5
              |&:hover $ {} $ :color (hsl 0 0 100 1)
          :schema $ quote String
        'style-doc-empty $ %{} 'CodeEntry
          :code $ quote $ defstyle style-doc-empty
            {} $ |& $ {} (:font-style :italic) (:opacity 0.5)
          :schema $ quote String
        'style-hint $ %{} 'CodeEntry
          :code $ quote $ def style-hint
            {}
              :color $ hsl 0 0 100 0.6
              :font-family ui/font-fancy
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-link $ %{} 'CodeEntry
          :code $ quote $ defstyle style-link
            {} $ |& $ {} (:cursor :pointer) (:font-size 14)
              :color $ hsl 200 50 80
          :schema $ quote String
        'style-local-link $ %{} 'CodeEntry
          :code $ quote $ defstyle style-local-link
            {}
              |& $ {} (:white-space :nowrap) (:margin "|0 2px")
              |span& $ {} $ :color (hsl 200 40 64)
              |span&:hover $ {} $ :color (hsl 200 60 76)
          :schema $ quote String
        'style-missing $ %{} 'CodeEntry
          :code $ quote $ def style-missing
            {} (:font-family "|Josefin Sans")
              :color $ hsl 10 60 50
              :font-size 20
              :font-weight 100
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-nothing $ %{} 'CodeEntry
          :code $ quote $ def style-nothing
            {}
              :color $ hsl 0 0 100 0.4
              :padding "|0 16px"
              :font-family "|Josefin Sans"
          :schema $ quote respo.schema/TextStyle
        'style-placeholder $ %{} 'CodeEntry
          :code $ quote $ defstyle style-placeholder
            {} $ :& $ {} (:font-size 12) (:font-style :italic)
              :color $ hsl 0 0 36
              :line-height |1
          :schema $ quote String
        'style-tiny $ %{} 'CodeEntry
          :code $ quote $ defstyle style-tiny
            {} $ :& $ {} (:font-size 12)
              :color $ hsl 0 0 36
              :line-height |1
          :schema $ quote String
        'style-usage $ %{} 'CodeEntry
          :code $ quote $ defstyle style-usage
            {}
              :& $ {} (:margin-right 8) (:opacity 0.8) (:cursor :pointer)
                :color $ hsl 0 0 80
              :&:hover $ {} $ :opacity 1
          :schema $ quote String
        'style-usage-def $ %{} 'CodeEntry
          :code $ quote $ defstyle style-usage-def
            {} $ :& $ {} (:line-height |20px)
          :schema $ quote String
        'style-usages $ %{} 'CodeEntry
          :code $ quote $ defstyle style-usages
            {} $ |& $ {} (:max-width |80%) (:justify-content :flex-end) (:flex-wrap :wrap) (:row-gap 12)
          :schema $ quote String
        'style-watcher $ %{} 'CodeEntry
          :code $ quote $ def style-watcher
            {}
              :color $ hsl 0 0 100 0.7
              :margin-left 8
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-watchers $ %{} 'CodeEntry
          :code $ quote $ def style-watchers
            {} (:display |inline-block) (:align-items |stretch) (:flex-direction |row)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'ui-missing $ %{} 'CodeEntry
          :code $ quote $ def ui-missing
            div
              {} $ :style style-missing
              <> "|Expression is missing!"
          :schema $ quote respo.schema/Element
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.page-editor $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp defeffect list-> >> <> span div a pre keyed-> keyed-element
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          respo.comp.inspect :refer $ comp-inspect
          app.comp.bookmark :refer $ comp-bookmark
          app.comp.expr :refer $ comp-expr
          app.theme :refer $ base-style-leaf base-style-expr
          app.style :as style
          app.util.dom :refer $ inject-style
          app.comp.draft-box :refer $ comp-draft-box
          app.comp.abstract :refer $ comp-abstract
          app.comp.theme-menu :refer $ comp-theme-menu
          app.comp.peek-def :refer $ comp-peek-def
          app.util :refer $ tree->cirru prepend-data bookmark-full-str
          app.util.dom :refer $ do-copy-logics!
          respo-alerts.core :refer $ use-confirm use-prompt
          app.comp.replace-name :refer $ use-replace-name-modal show-replace-plugin! render-replace-plugin
          app.comp.picker-notice :refer $ comp-picker-notice
          respo-md.comp.md :refer $ comp-md-block
          app.comp.gen-code-box :refer $ use-gen-code-box reset-gen-code-box! open-gen-code-box! render-gen-code-box
          app.schema :as app-schema
    'app.comp.page-files $ %{} 'FileEntry
      :defs $ {}
        'comp-file $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-file (states selected-ns defs-dict highlights)
            let
                cursor $ respo.core/state-cursor states
                state $ respo.core/pick-state states
                  quote $ Map Tag String
                  {} $ :def-text |
                duplicate-plugin $ use-prompt (>> states :duplicate)
                  {} (:initial selected-ns) (:text "|a namespace:")
                add-plugin $ use-prompt (>> states :add)
                  {} $ :text "|New definition:"
              div
                {} $ :class-name $ str-spaced css/column css-file
                div ({}) (<> |File style/title) (space-x 16)
                  span $ {} (:inner-text |Draft) (:class-name style/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/DispatchOp :writer/draft-ns selected-ns
                      , &unit
                  span $ {} (:inner-text |Clone) (:class-name style/button)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show duplicate-plugin d! $ fn (raw-result)
                        fn-type $ Fn String $ -> Unit
                        let
                            result $ decode-map-as raw-result 'String
                          if
                            &str:includes? (decode-map-as result 'String) |.
                            d! $ app.schema/DispatchOp :ir/clone-ns result
                            d! $ app.schema/DispatchOp :notify/push-message $ [] :warn (str "|Not a good name: " result)
                        , &unit
                      , &unit
                div ({})
                  span $ {} (:inner-text selected-ns) (:style style-link)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/DispatchOp :writer/edit $ app.schema/BookmarkTarget :ns selected-ns
                      , &unit
                  space-x 16
                  comp-icon :plus
                    {} (:font-size 14)
                      :color $ hsl 0 0 70
                      :cursor :pointer
                    fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show add-plugin d! $ fn (raw-result)
                        fn-type $ Fn String $ -> Unit
                        let
                            result $ decode-map-as raw-result 'String
                          let
                              text $ trim result
                            when-not (blank? text)
                              d! $ app.schema/DispatchOp :ir/add-def $ [] selected-ns text
                        , &unit
                      , &unit
                ; div ({})
                  input $ {}
                    :value $ .unwrap-or (get state :def-text) |
                    :placeholder |filter...
                    :style style-input
                    :on-input $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ assoc state :def-text (:value e)
                      , &unit
                space-y 8
                list->
                  {} (:class-name css/expand)
                    :style $ {} $ :padding-bottom 120
                  -> defs-dict keys (&set:to-list)
                    filter $ fn (def-text)
                      &str:includes? (assert-type def-text String)
                        .unwrap-or (get state :def-text) |
                    sort &compare
                    map $ fn (def-text)
                      [] def-text $ let
                          confirm-remove-plugin $ use-confirm
                            >> states $ str :rm def-text
                            {} $ :text $ str "|Sure to remove def: " def-text "| ?"
                        div
                          {}
                            :class-name $ str-spaced css/row-parted style-def |hoverable
                            :style $ if
                              any? (&set:to-list highlights)
                                fn (bookmark)
                                  fn-type $ Fn app.bookmark/%bookmark $ -> Bool
                                  match bookmark
                                    (:def namespace definition focus)
                                      and (= namespace selected-ns) (= definition def-text)
                                    (:ns namespace focus) false
                              {} $ :color :white
                              {}
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state
                              d! $ app.schema/DispatchOp :writer/edit $ app.schema/BookmarkTarget :def selected-ns def-text
                              , &unit
                          div
                            {} $ :class-name css/row
                            <> def-text
                            space-x 8
                            <>
                              &str:replace
                                .unwrap-or (get defs-dict def-text) |
                                , &newline |
                              , style-def-doc
                          space-x 16
                          span
                            {}
                              :class-name $ str-spaced |is-minor style-remove
                              :on-click $ fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn *dispatch-op (-> Unit) (:features :io :state)
                                  -> Unit
                                  :features :io :state
                                .show confirm-remove-plugin d! $ fn () $ d! (app.schema/DispatchOp :ir/remove-def def-text)
                                , &unit
                            comp-i :x 12 $ hsl 0 0 80 0.5
                          .ui confirm-remove-plugin
                .ui duplicate-plugin
                .ui add-plugin
          :schema $ quote $ Fn app.client-updater/States String (Map String String) (Set app.bookmark/%bookmark) (-> respo.schema/Component) (:features :io :state)
        'comp-namespace-list $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-namespace-list (states ns-dict selected-ns ns-highlights)
            let
                state $ respo.core/pick-state states
                  quote $ Map Tag app.schema/WireValue
                  assert-type ({}) (Map Tag app.schema/WireValue)
                filter-text $ match (get state :ns-text)
                  (:some v) (decode-map-as v 'String)
                  (:none) |
                plugin-add-ns $ use-prompt (>> states :add-ns)
                  {} $ :text "|New namespace:"
              div
                {} $ :class-name $ str-spaced css/column style-list
                div
                  {} $ :class-name style/title
                  <> |Namespaces
                  space-x 8
                  comp-icon :plus
                    {} (:size 14)
                      :color $ hsl 0 0 70
                      :style $ {} $ :cursor :pointer
                    fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      .show plugin-add-ns d! $ fn (result)
                        fn-type $ Fn String $ -> Unit
                        let
                            text $ trim $ decode-map-as result 'String
                          when-not (blank? text)
                            d! $ app.schema/DispatchOp :ir/add-ns text
                          , &unit
                      , &unit
                space-y 8
                respo.core/data-list->
                  {} (:class-name css/expand)
                    :style $ {} $ :padding-bottom 120
                  map (namespace-entries ns-dict filter-text)
                    fn (pair)
                      fn-type $ Fn (Tuple String String)
                        -> $ Tuple String respo.schema/Component
                      let[] (ns-text ns-doc) pair $ [] ns-text $ comp-ns-entry (>> states ns-text) ns-text ns-doc
                        = selected-ns $ Some ns-text
                        , ns-highlights
                .ui plugin-add-ns
          :schema $ quote $ Fn app.client-updater/States (Map String String) (Option String) (Set String) (-> respo.schema/Component) (:features :io :state)
        'comp-ns-entry $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-ns-entry (states ns-text ns-doc selected? ns-highlights)
            let
                plugin-rm-ns $ use-confirm (>> states :rm-ns)
                  {} $ :text $ str "|Sure to remove namespace: " ns-text "| ?"
                has-highlight? $ includes? ns-highlights ns-text
              div
                {}
                  :class-name $ str-spaced css/row-parted style-ns $ if selected? "|hoverable is-selected" |hoverable
                  :style $ if has-highlight?
                    {} $ :color :white
                    {}
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op $ -> Unit
                      -> Unit
                    d! $ app.schema/DispatchOp :session/select-ns ns-text
                    , &unit
                let
                    pieces $ split ns-text |.
                  span ({})
                    <>
                      str
                        join-string (butlast pieces) |.
                        , |.
                      {} $ :color $ if has-highlight? (hsl 0 0 76) (hsl 0 0 50)
                    <> $ .unwrap-or (last pieces) |
                    space-x 8
                    <> ns-doc style-ns-doc
                span
                  {}
                    :class-name $ str-spaced |is-minor style-remove
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op $ -> Unit
                        -> Unit
                      .prevent-default! $ js-ffi.browser/mouse-event-host $ :original-event e
                      .show plugin-rm-ns d! $ fn () $ d! (app.schema/DispatchOp :ir/remove-ns ns-text)
                      , &unit
                  comp-i :x 12 $ hsl 0 0 80 0.6
                .ui plugin-rm-ns
          :schema $ quote $ Fn app.client-updater/States String String Bool (Set String) (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-page-files $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-page-files (states selected-ns router-data)
            let
                highlights $ distinct-values $ filter-map-kv
                  decode-map-as
                    .unwrap-or (get router-data :highlights) ({})
                    Map String app.schema/WireValue
                  fn (sid raw)
                    fn-type $ Fn String app.schema/WireValue $ -> (MapEntryDecision String app.bookmark/%bookmark)
                    MapEntryDecision :keep sid $ app.bookmark/read-bookmark raw
                ns-highlights $ map highlights $ fn (bookmark)
                  fn-type $ Fn app.bookmark/%bookmark $ -> String
                  match bookmark
                    (:ns namespace focus) namespace
                    (:def namespace definition focus) namespace
                peeking-file $ app.schema/read-optional-file-entry $ .unwrap-or (get router-data :peeking-file) None
              div
                {} $ :class-name $ str-spaced css/flex css/row style-container
                comp-namespace-list (>> states :ns)
                  match (get router-data :ns-dict)
                    (:some v)
                      decode-map-as v $ Map String String
                    (:none)
                      assert-type ({}) (Map String String)
                  , selected-ns ns-highlights
                space-x 24
                match selected-ns
                  (:some ns-name)
                    div ({})
                      comp-file (>> states ns-name) ns-name
                        match (get router-data :defs-dict)
                          (:some v)
                            decode-map-as v $ Map String String
                          (:none)
                            assert-type ({}) (Map String String)
                        , highlights
                  (:none) (render-empty)
                space-x 32
                comp-changed-files (>> states :files)
                  match (get router-data :changed-files)
                    (:some v)
                      decode-map-as v $ Map String app.schema/WireValue
                    (:none)
                      assert-type ({}) (Map String app.schema/WireValue)
                ; comp-inspect selected-ns router-data style-inspect
                match peeking-file
                  (:some file)
                    div ({})
                      comp-file-replacer (>> states :replacer) file $ match (get router-data :source-templates)
                        (:some v)
                          decode-map-as v $ Map Tag String
                        (:none)
                          assert-type ({}) (Map Tag String)
                  (:none) (render-empty)
          :schema $ quote $ Fn app.client-updater/States (Option String) (Map Tag app.schema/WireValue) (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'css-file $ %{} 'CodeEntry
          :code $ quote $ defstyle css-file
            {} $ |$0 $ {} (:width 360) (:overflow :auto) (:padding-top 24)
          :schema $ quote String
        'namespace-entries $ %{} 'CodeEntry
          :code $ quote $ defn namespace-entries (ns-dict filter-text)
            -> ns-dict (&map:to-list)
              filter $ fn (pair)
                fn-type $ Fn (Tuple String String) (-> Bool)
                includes?
                  join-string
                    rest $ split (nth pair 0) |.
                    , |.
                  , filter-text
              sort $ fn (a b)
                fn-type $ Fn (Tuple String String) (Tuple String String) (-> Number)
                &compare (nth a 0) (nth b 0)
          :schema $ quote $ Fn (Map String String) String
            -> $ List $ Tuple String String
          :tests $ [] $ %{} 'TestEntry (:name |typed-namespace-order-doc-and-filter)
            :code $ quote $ let
                entries $ {} (|z.main "|末尾🐈") (|a.other |Other) (|a.main |Main) (|solo |Single)
              assert=
                [] ([] |a.main |Main) ([] |a.other |Other) ([] |solo |Single) ([] |z.main "|末尾🐈")
                namespace-entries entries |
              assert=
                [] ([] |a.main |Main) ([] |z.main "|末尾🐈")
                namespace-entries entries |main
              assert= ([]) (namespace-entries entries |missing)
              assert= ([])
                namespace-entries ({}) |
            :tags $ #{} :unit
        'render-empty $ %{} 'CodeEntry
          :code $ quote $ defn render-empty ()
            div
              {} (:class-name css/font-fancy)
                :style $ {} (:width 280)
                  :color $ hsl 0 0 100 0.5
                  :padding "|60px 0"
              <> |Empty
          :schema $ quote $ Fn (-> respo.schema/Element)
        'style-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-container
            {} $ |& $ {} (:padding "|0px 16px")
          :schema $ quote String
        'style-def $ %{} 'CodeEntry
          :code $ quote $ defstyle style-def
            {}
              |& $ {} (:padding "|0 8px") (:position :relative)
                :color $ hsl 0 0 74
                :border-radius |8px
              (str "|& ." style-remove)
                {} (:opacity 0) (:transition-duration |200ms)
              (str "|&:hover ." style-remove)
                {} $ :opacity 1
          :schema $ quote String
        'style-def-doc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-def-doc
            {} $ |& $ {}
              :color $ hsl 0 0 100 0.5
              :max-width |120px
              :overflow :hidden
              :white-space :nowrap
              :text-overflow :ellipsis
              :font-family ui/font-fancy
              :white-space :nowrap
          :schema $ quote String
        'style-inspect $ %{} 'CodeEntry
          :code $ quote $ def style-inspect
            {} (:opacity 1)
              :background-color $ hsl 0 0 100
              :color :black
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-link $ %{} 'CodeEntry
          :code $ quote $ def style-link
            {} $ :cursor :pointer
          :schema $ quote $ Map Tag respo-ui.schema/StyleValue
        'style-list $ %{} 'CodeEntry
          :code $ quote $ defstyle style-list
            {} $ |& $ {} (:width 360) (:overflow :auto) (:padding-top 24)
          :schema $ quote String
        'style-ns $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ns
            {}
              |& $ {} (:cursor :pointer) (:vertical-align :middle) (:position :relative) (:padding "|0 8px")
                :color $ hsl 0 0 74 1
                :border-radius |8px
              (str "|& ." style-remove)
                {} (:opacity 0) (:transition-duration |200ms)
              (str "|&:hover ." style-remove)
                {} $ :opacity 1
          :schema $ quote String
        'style-ns-doc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-ns-doc
            {} $ |& $ {}
              :color $ hsl 0 0 100 0.5
              :white-space :nowrap
              :max-width |120px
              :display :inline-block
              :overflow :hidden
              :text-overflow :ellipsis
              :vertical-align :middle
              :font-family ui/font-fancy
          :schema $ quote String
        'style-remove $ %{} 'CodeEntry
          :code $ quote $ defstyle style-remove
            {}
              |& $ {}
                :color $ hsl 0 50 70
                :font-size 12
                :cursor :pointer
                :vertical-align :middle
                :line-height |12px
              |&:hover $ {}
                :color $ hsl 0 50 90
                :transform "|scale(1.1)"
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.page-files $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp list-> >> <> span div pre input button a
          respo.css :refer $ defstyle
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          app.comp.changed-files :refer $ comp-changed-files
          keycode.core :as keycode
          app.comp.file-replacer :refer $ comp-file-replacer
          app.util.shortcuts :refer $ on-window-keydown
          respo-alerts.core :refer $ use-prompt use-confirm comp-select
          feather.core :refer $ comp-icon comp-i
          app.schema :as app-schema
    'app.comp.page-members $ %{} 'FileEntry
      :defs $ {}
        'comp-page-members $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-page-members (router-data session-id)
            div
              {} (:class-name css/flex) (:style style-members)
              respo.core/data-list-> ({})
                -> (&map:to-list router-data)
                  map $ fn (entry)
                    fn-type $ Fn (Tuple String app.schema/WireValue)
                      -> $ Tuple String respo.schema/Element
                    let[] (id raw-member) entry $ let
                        member $ decode-map-as raw-member $ Map Tag app.schema/WireValue
                        user $ match (get member :user)
                          (:some u)
                            decode-map-as u $ Map Tag app.schema/WireValue
                          (:none)
                            assert-type ({}) (Map Tag app.schema/WireValue)
                        name $ .unwrap-or
                          app.schema/read-optional-text $ get user :nickname
                          , |Guest
                        bookmark $ match (get member :bookmark)
                          (:some b) (app.bookmark/read-optional-bookmark b)
                          (:none) None
                        page $ match (get member :page)
                          (:some p) (decode-map-as p 'Tag)
                          (:none) :unknown
                      [] id $ div
                        {} (:class-name style-row)
                          :on-click $ on-watch id
                        <>
                          str name $ if (= id session-id) "| (yourself)" |
                          , style-name
                        space-x 32
                        <> (str page) style-page-name
                        space-x 32
                        match bookmark
                          (:some value)
                            <> (app.bookmark/preview value) style-bookmark
                          (:none)
                            div $ {}
                        space-x 32
                        respo.core/show (= id session-id)
                          a
                            {}
                              :href $ watching-url (js-ffi.browser/location-href) id
                              :target |_blank
                              :style $ {} $ :color (hsl 240 80 80)
                            <> "|Watching url"
          :schema $ quote $ Fn (Map String app.schema/WireValue) String (-> respo.schema/Component) (:features :js-ffi :state)
        'on-watch $ %{} 'CodeEntry
          :code $ quote $ defn on-watch (session-id)
            fn (event dispatch!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op $ -> Unit
                -> Unit
              dispatch! $ app.updater.router/route-op $ app.updater.router/Route :watching session-id
          :schema $ quote $ Fn String
            -> $ Fn respo.schema/RespoEvent
              Fn *dispatch-op $ -> Unit
              -> Unit
        'style-bookmark $ %{} 'CodeEntry
          :code $ quote $ def style-bookmark
            {} (:font-family |Menlo,monospace) (:min-width 200) (:display :inline-block)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-members $ %{} 'CodeEntry
          :code $ quote $ def style-members
            {} $ :padding "|40px 16px 0 16px"
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-name $ %{} 'CodeEntry
          :code $ quote $ def style-name
            {} (:min-width 160) (:display :inline-block)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-page-name $ %{} 'CodeEntry
          :code $ quote $ defstyle style-page-name
            {} $ |& $ {} (:min-width 160) (:display :inline-block)
          :schema $ quote String
        'style-row $ %{} 'CodeEntry
          :code $ quote $ defstyle style-row
            {}
              |& $ {} (:cursor :pointer) (:padding "|0 8px") (:border-radius |4px) (:transition-duration |300ms)
              |&:hover $ {} $ :background-color (hsl 0 0 100 0.14)
          :schema $ quote String
        'watching-url $ %{} 'CodeEntry
          :code $ quote $ defn watching-url (href session-id)
            let
                url $ js-ffi.shared/url-snapshot $ js-ffi.shared/url-create href href
                params $ js-ffi.shared/search-params-create $ :search url
              .set! params |watching session-id
              .to-string $ js-ffi.shared/url-create
                str (:pathname url) |? (.to-string params) (:hash url)
                :href url
          :schema $ quote $ Fn String String (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.page-members $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.css :refer $ defstyle
          respo.core :refer $ defcomp <> list-> span div a
          respo.comp.space :refer $ space-x space-y
          app.bookmark :refer $ Bookmark
          app.schema :as app-schema
    'app.comp.peek-def $ %{} 'FileEntry
      :defs $ {}
        'comp-peek-def $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-peek-def (entry)
            let
                doc $ :doc entry
                simple-expr $ app.schema/read-node $ :code entry
              div
                {} $ :class-name $ str-spaced css/row style-peek-def
                <>
                  stringify-s-expr $ tree->cirru simple-expr
                  {} (:font-family "|Source Code Pro, Iosevka,Consolas,monospace") (:white-space :nowrap) (:overflow :hidden) (:text-overflow :ellipsis) (:max-width 480)
                space-x 8
                if (blank? doc) (<> |...doc... style-empty-doc) (<> doc style-doc)
                comp-icon :delete
                  {} (:font-size 14)
                    :color $ hsl 0 90 70
                    :cursor :pointer
                    :margin-left 8
                  fn (_event d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/DispatchOp :writer/hide-peek None
                    , &unit
          :schema $ quote $ Fn app.schema/CodeEntry (-> respo.schema/Component)
        'style-doc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-doc
            {} $ |& $ {} (:font-family ui/font-fancy)
          :schema $ quote String
        'style-empty-doc $ %{} 'CodeEntry
          :code $ quote $ defstyle style-empty-doc
            {} $ |& $ {} (:font-style :italic) (:opacity 0.6)
          :schema $ quote String
        'style-peek-def $ %{} 'CodeEntry
          :code $ quote $ defstyle style-peek-def
            {}
              |& $ {} (:align-items :center) (:font-size 12) (:line-height |1.5em) (:position :fixed) (:bottom 4) (:opacity 0.5)
              |&:hover $ {} $ :opacity 1
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.peek-def $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp >> <> span div pre input button a
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          app.util :refer $ stringify-s-expr tree->cirru
          feather.core :refer $ comp-icon
          respo-ui.css :as css
          respo.css :refer $ defstyle
          app.schema :as app-schema
    'app.comp.picker-notice $ %{} 'FileEntry
      :defs $ {}
        'comp-picker-notice $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-picker-notice (choices target-node)
            let
                imported-names $ match (get choices :imported)
                  (:some v)
                    decode-map-as v $ Map String $ List String
                  (:none)
                    assert-type ({})
                      Map String $ List String
                defined-names $ match (get choices :defined)
                  (:some v)
                    decode-map-as v $ Set String
                  (:none)
                    assert-type (#{}) (Set String)
                render-code $ fn (text)
                  fn-type $ Fn String $ -> respo.schema/Element
                  span $ {} (:inner-text text) (:class-name css-name-code)
                    :on-click $ fn (e d!)
                      fn-type $ Fn respo.schema/RespoEvent
                        Fn *dispatch-op (-> Unit) (:features :io :state)
                        -> Unit
                        :features :io :state
                      d! $ app.schema/DispatchOp :writer/pick-node text
                hint $ match target-node
                  (:none) |
                  (:some node)
                    match node
                      (app.schema/CirruLeafShape leaf) (:text leaf)
                      (app.schema/CirruExprShape _expr) |
                hint-func $ fn (text)
                  fn-type $ Fn String $ -> Bool
                  if (blank? hint) true $ includes? text hint
              div
                {} $ :class-name css-picker-container
                div
                  {} $ :class-name css-picker-tip
                  <> "|Picker mode..."
                comp-icon :x
                  {} (:size 18)
                    :color $ hsl 200 80 70 0.6
                    :style $ {} (:cursor :pointer) (:position :absolute) (:top 4) (:right 4)
                  fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    d! $ app.schema/DispatchOp :writer/picker-mode
                respo.core/data-list->
                  {} $ :class-name style-list-container
                  -> imported-names (&map:to-list)
                    filter $ fn (pair)
                      fn-type $ Fn
                        Tuple String $ List String
                        -> Bool
                      any? (nth pair 1) hint-func
                    sort $ fn (a b)
                      fn-type $ Fn
                        Tuple String $ List String
                        Tuple String $ List String
                        -> Number
                      let
                          compared $ &compare
                            .len $ nth a 1
                            .len $ nth b 1
                        if (= 0 compared)
                          &compare (nth a 0) (nth b 0)
                          , compared
                    map $ fn (pair)
                      fn-type $ Fn
                        Tuple String $ List String
                        -> $ Tuple String respo.schema/Element
                      let[] (namespace names) pair $ [] namespace $ respo.core/data-list->
                        {} (:title namespace) (:class-name style-list-container)
                        map names $ fn (text)
                          fn-type $ Fn String $ -> (Tuple String respo.schema/Element)
                          [] text $ render-code text
                space-y 6
                let
                    names $ -> defined-names (&set:to-list) (filter hint-func) (sort)
                  respo.core/show
                    not $ empty? names
                    respo.core/data-list->
                      {} $ :class-name style-list-container
                      map names $ fn (text)
                        fn-type $ Fn String $ -> (Tuple String respo.schema/Element)
                        [] text $ render-code text
          :schema $ quote $ Fn (Map Tag schema/WireValue) (Option schema/CirruNode) (-> respo.schema/Component) (:features :js-ffi :state)
        'css-name-code $ %{} 'CodeEntry
          :code $ quote $ defstyle css-name-code
            {}
              |$0 $ {} (:font-family ui/font-code) (:cursor :pointer) (:font-size 11) (:margin-bottom 4) (:word-break :none) (:line-height |12px) (:border-radius |4px)
                :color $ hsl 0 0 90
                :background-color $ hsl 0 0 50 0.2
                :padding "|2px 2px"
                :display :inline-block
              |$0:hover $ {}
                :background-color $ hsl 0 0 30 1
                :color $ hsl 0 0 100
          :schema $ quote String
        'css-picker-container $ %{} 'CodeEntry
          :code $ quote $ defstyle css-picker-container
            {} $ |$0 $ ui/merge-styles ui/column
              {} (:padding "|2px 4px") (:position |fixed) (:line-height |1.6em) (:top |6px) (:left |50%) (:transform "|translate(-50%,0)") (:margin |auto) (:z-index |100) (:border-radius |4px) (:max-width |66vw) (:min-height |40px) (:min-width |200px)
                :border $ str "|1px solid " $ hsl 0 0 70 0.4
                :background-color $ hsl 0 0 20 0.7
          :schema $ quote String
        'css-picker-tip $ %{} 'CodeEntry
          :code $ quote $ defstyle css-picker-tip
            {} $ |$0 $ {} (:font-family ui/font-fancy) (:font-size 28) (:font-weight 300) (:line-height |21px) (:cursor :pointer) (:position :absolute) (:right 4) (:bottom 4) (:z-index -1)
              :color $ hsl 0 0 90 0.4
          :schema $ quote String
        'style-list-container $ %{} 'CodeEntry
          :code $ quote $ defstyle style-list-container
            {} $ |$0 $ ui/merge-styles ui/row
              {} (:flex-wrap |wrap) (:column-gap |4px)
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.picker-notice $ :require
          respo.core :refer $ defcomp list-> >> <> span div a pre
          respo-ui.core :as ui
          respo.util.format :refer $ hsl
          respo.css :refer $ defstyle
          respo.comp.space :refer $ space-x space-y
          feather.core :refer $ comp-icon
          app.schema :as schema
    'app.comp.profile $ %{} 'FileEntry
      :defs $ {}
        'comp-profile $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-profile (states user sid router-data)
            let
                rename-plugin $ use-prompt (>> states :rename)
                  {}
                    :initial $ .unwrap-or (get user :nickname) |
                    :text "|Pick a nickname:"
              div
                {}
                  :class-name $ str-spaced css/row css/flex
                  :style $ {} $ :padding "|24px 16px"
                div
                  {} $ :class-name css/flex
                  div ({})
                    <>
                      str "|Hello! " $ match (get user :nickname)
                        (:some v) (app.schema/wire->str v)
                        (:none) |
                      str-spaced css/font-fancy style-greet
                    space-x 4
                    comp-icon :edit-2
                      {} (:font-size 14)
                        :color $ hsl 0 0 40
                        :cursor :pointer
                      fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        .show rename-plugin d! $ fn (raw-result)
                          fn-type $ Fn String $ -> Unit
                          let
                              result $ decode-map-as raw-result 'String
                            d! $ app.schema/DispatchOp :user/nickname $ trim result
                          , &unit
                        , &unit
                    space-x 8
                    <>
                      str "|id: " $ match (get user :name)
                        (:some v) (app.schema/wire->str v)
                        (:none) |
                      , style-id
                  space-y 80
                  div ({})
                    button $ {} (:inner-text "|Log out") (:class-name style/button) (:on-click on-log-out)
                  .ui rename-plugin
                div
                  {} (:class-name css/flex)
                    :style $ {} $ :flex 3
                  comp-page-members
                    decode-map-as
                      .unwrap-or (get router-data :members) (app.util/empty-wire-map)
                      Map String app.schema/WireValue
                    , sid
          :schema $ quote $ Fn app.client-updater/States (Map Tag schema/WireValue) String (Map Tag schema/WireValue) (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'on-log-out $ %{} 'CodeEntry
          :code $ quote $ defn on-log-out (e dispatch!)
            dispatch! $ app.schema/DispatchOp :user/log-out
            js-ffi.browser/storage-remove! $ :storage-key config/site
            , &unit
          :schema $ quote $ Fn respo.schema/RespoEvent
            Fn *dispatch-op $ -> Unit
            -> Unit
            :features :js-ffi
        'style-greet $ %{} 'CodeEntry
          :code $ quote $ defstyle style-greet
            {} $ |& $ {} (:font-size 40) (:font-weight 100)
              :color $ hsl 0 0 100 0.8
          :schema $ quote String
        'style-id $ %{} 'CodeEntry
          :code $ quote $ def style-id
            {} (:font-family "|Josefin Sans") (:font-weight 100)
              :color $ hsl 0 0 60
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.profile $ :require
          respo.util.format :refer $ hsl
          app.schema :as schema
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> <> span div button input a
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          app.config :as config
          feather.core :refer $ comp-i comp-icon
          respo-alerts.core :refer $ use-prompt
          respo.css :refer $ defstyle
          app.comp.page-members :refer $ comp-page-members
          app.util :as app-util
    'app.comp.replace-name $ %{} 'FileEntry
      :defs $ {}
        '%rename-plugin $ %{} 'CodeEntry
          :code $ quote $ def %rename-plugin %rename-plugin0
          :schema $ quote EnumDef
        '%rename-plugin0 $ %{} 'CodeEntry
          :code $ quote $ def %rename-plugin0
            defenum %rename-plugin0 (:impls RenamePluginTrait)
              :rename-plugin respo.schema/Component (List Tag) RenameState
          :schema $ quote EnumDef
        'RenamePluginImpl $ %{} 'CodeEntry
          :code $ quote $ defimpl %rename-plugin0 RenamePluginTrait
            .render $ fn (self)
              fn-type $ Fn app.comp.replace-name/%rename-plugin0 $ -> respo.schema/Component
              match self $
                :rename-plugin node cursor s
                , node
            .show $ fn (self d!)
              fn-type $ Fn app.comp.replace-name/%rename-plugin0
                Fn *dispatch-op $ -> Unit
                -> Unit
              match self $
                :rename-plugin node cursor state
                do
                  app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ ->
                    assert-type ({}) (Map app.schema/WireValue app.schema/WireValue)
                    assoc :old-name |
                    assoc :new-name |
                    assoc :show? true
                  js-ffi.browser/set-timeout!
                    fn ()
                      fn-type $ Fn $ -> Unit
                      select-replace-input!
                    , 0
                  , &unit
            .close $ fn (self d!)
              fn-type $ Fn app.comp.replace-name/%rename-plugin0
                Fn *dispatch-op $ -> Unit
                -> Unit
              match self $
                :rename-plugin node cursor state
                app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ ->
                  assert-type ({}) (Map app.schema/WireValue app.schema/WireValue)
                  assoc :old-name $ :old-name state
                  assoc :new-name $ :new-name state
                  assoc :show? false
          :schema $ quote Impl
        'RenamePluginTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait RenamePluginTrait
            .render $ Fn app.comp.replace-name/%rename-plugin0 $ -> respo.schema/Component
            .show $ Fn app.comp.replace-name/%rename-plugin0
              Fn *dispatch-op $ -> Unit
              -> Unit
            .close $ Fn app.comp.replace-name/%rename-plugin0
              Fn *dispatch-op $ -> Unit
              -> Unit
          :schema $ quote Trait
        'RenameState $ %{} 'CodeEntry
          :code $ quote $ defstruct RenameState (:old-name String) (:new-name String) (:show? Bool)
          :schema $ quote StructDef
        'ReplaceInputHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ReplaceInputHost
            .select! $ Fn app.comp.replace-name/ReplaceInputHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :select! |select
          :schema $ quote Trait
        'render-replace-plugin $ %{} 'CodeEntry
          :code $ quote $ defn render-replace-plugin (plugin) (.render plugin)
          :schema $ quote $ Fn app.comp.replace-name/%rename-plugin (-> respo.schema/Component)
        'select-replace-input! $ %{} 'CodeEntry
          :code $ quote $ defn select-replace-input! ()
            match (js-ffi.browser/query-selector |#replace-input)
              (:some el)
                .select! $ js-ffi.browser/selectable-element-host el
              (:none) &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'show-replace-plugin! $ %{} 'CodeEntry
          :code $ quote $ defn show-replace-plugin! (plugin d!) (.show plugin d!)
          :schema $ quote $ Fn app.comp.replace-name/%rename-plugin
            Fn *dispatch-op $ -> Unit
            -> Unit
        'use-replace-name-modal $ %{} 'CodeEntry
          :code $ quote $ defn use-replace-name-modal (states on-replace)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List Tag
                state $ decode-map-as
                  merge
                    ->
                      assert-type ({}) (Map Tag app.schema/WireValue)
                      assoc :old-name |
                      assoc :new-name |
                      assoc :show? false
                    match (app.schema/map-field states :data)
                      (:none)
                        assert-type ({}) (Map Tag app.schema/WireValue)
                      (:some raw) (app.schema/open-state-fields raw)
                  , RenameState
                on-submit $ fn (d!)
                  fn-type $ Fn
                    Fn *dispatch-op $ -> Unit
                    -> Unit
                  when
                    and
                      not $ blank? $ :old-name state
                      not $ = (:new-name state) |
                    on-replace (:old-name state) (:new-name state) d!
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire (assoc state :show? false)
                  , &unit
                node $ comp-modal
                  {} (:title "|Replace variable")
                    :style $ {} $ :width 240
                    :container-style $ {}
                    :render-body $ fn (on-close)
                      fn-type $ Fn
                        Fn
                          Fn *dispatch-op $ -> Unit
                          -> Unit
                        -> respo.schema/Element
                      div
                        {} $ :style $ merge ui/column
                          {} $ :padding "|8px 16px"
                        div ({})
                          input $ {} (:placeholder |from...)
                            :style $ merge ui/input $ {} (:font-family ui/font-code)
                            :value $ :old-name state
                            :autofocus true
                            :id |replace-input
                            :on-input $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op $ -> Unit
                                -> Unit
                              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                                assoc state :old-name $ respo.core/event-value e
                        respo.comp.space/space-y 8
                        div ({})
                          input $ {} (:placeholder |to...)
                            :style $ merge ui/input $ {} (:font-family ui/font-code)
                            :on-input $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op $ -> Unit
                                -> Unit
                              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                                assoc state :new-name $ respo.core/event-value e
                            :value $ :new-name state
                            :on-keydown $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op $ -> Unit
                                -> Unit
                              when
                                = |Enter $ :key $ respo.core/keyboard-info e
                                on-submit d!
                              , &unit
                        respo.comp.space/space-y 8
                        div
                          {} $ :style ui/row-parted
                          span $ {}
                          button $ {} (:style ui/button) (:inner-text |Replace)
                            :on-click $ fn (e d!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op $ -> Unit
                                -> Unit
                              on-submit d!
                  :show? state
                  fn (d!)
                    fn-type $ Fn
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire (assoc state :show? false)
              %rename-plugin0 :rename-plugin node cursor state
          :schema $ quote $ Fn app.client-updater/States
            Fn String String
              Fn *dispatch-op $ -> Unit
              -> Unit
            -> app.comp.replace-name/%rename-plugin
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.replace-name $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp <> span div pre input button img a br
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          respo-alerts.core :refer $ comp-modal
          app.schema :as app-schema
    'app.comp.search $ %{} 'FileEntry
      :defs $ {}
        'SearchState $ %{} 'CodeEntry
          :code $ quote $ def SearchState
            defstruct :SearchState (:query String) (:selection Number) (:mode Tag)
          :schema $ quote StructDef
        'bookmark->str $ %{} 'CodeEntry
          :code $ quote $ defn bookmark->str (bookmark)
            match bookmark
              (:def ns' def' f) (str ns' |/ def')
              (:ns ns' f) ns'
          :schema $ quote $ Fn app.bookmark/%bookmark (-> String)
        'comp-no-results $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-no-results ()
            div
              {} $ :style $ merge ui/row-middle
                {} (:padding 8) (:font-family ui/font-fancy)
                  :color $ hsl 0 0 60
                  :font-weight 300
              <> "|No results"
          :schema $ quote $ Fn (-> respo.schema/Component)
        'comp-search $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-search (states router-data)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                state $ respo.core/pick-state states 'app.comp.search/SearchState initial-state
                def-candidates $ search-candidates router-data (:query state) :def
                ns-candidates $ search-candidates router-data (:query state) :ns
              div
                {} $ :class-name $ str-spaced css/expand css/row css-search
                div
                  {} (:class-name css/column)
                    :style $ {} (:width 320) (:height |100%)
                  div ({})
                    input $ {} (:placeholder "|Type to search...")
                      :value $ :query state
                      :class-name $ str-spaced style/input |search-input
                      :style $ {} $ :width |100%
                      :on-input $ on-input state cursor
                      :on-keydown $ on-keydown state
                        if
                          = :ns $ :mode state
                          , ns-candidates def-candidates
                        , cursor
                  respo.core/show (empty? def-candidates) (comp-no-results)
                  respo.core/data-list->
                    {} $ :class-name $ str-spaced css/expand style-body
                    -> def-candidates (take 20)
                      map-indexed $ fn (idx bookmark)
                        fn-type $ Fn Number app.bookmark/%bookmark $ -> (Tuple String respo.schema/Element)
                        let
                            text $ bookmark->str bookmark
                            selected? $ and
                              = :def $ :mode state
                              = idx $ :selection state
                          [] text $ match bookmark
                            (:def ns' def' f)
                              div
                                {}
                                  :class-name $ str-spaced |hoverable style-candidate $ if selected? style-highlight |
                                  :on-click $ on-select bookmark cursor
                                <> def'
                                space-x 8
                                <> ns' $ str-spaced style-candidate-ns $ if selected? style-highlight |
                            _ $ div $ {}
                div
                  {} (:class-name css/column)
                    :style $ {} (:width 320) (:height |100%)
                  space-y 32
                  respo.core/show (empty? ns-candidates) (comp-no-results)
                  respo.core/data-list->
                    {} $ :class-name $ str-spaced css/expand style-body
                    -> ns-candidates (take 20)
                      map-indexed $ fn (idx bookmark)
                        fn-type $ Fn Number app.bookmark/%bookmark $ -> (Tuple String respo.schema/Element)
                        match bookmark
                          (:ns namespace focus)
                            [] namespace $ let
                                pieces $ split namespace |.
                                selected? $ and
                                  = :ns $ :mode state
                                  = idx $ :selection state
                              div
                                {}
                                  :class-name $ str-spaced |hoverable css/row-middle style-candidate $ if selected? style-highlight |
                                  :on-click $ on-select bookmark cursor
                                span ({})
                                  <>
                                    str
                                      join-string (butlast pieces) |.
                                      , |.
                                    {} $ :color $ hsl 0 0 50
                                  <>
                                    .unwrap-or (last pieces) |
                                    , style-last-piece
                                space-x 8
                                span $ {} (:inner-text |import) (:class-name style-use-ns)
                                  :on-click $ fn (e d!)
                                    fn-type $ Fn respo.schema/RespoEvent
                                      Fn *dispatch-op (-> Unit) (:features :io :state)
                                      -> Unit
                                      :features :io :state
                                    d! $ app.schema/DispatchOp :analyze/use-import-def bookmark
                                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire initial-state
                          (:def _namespace _name _focus) (raise |Expected-namespace-search-candidate)
                div $ {} $ :class-name css/flex
                div
                  {} (:class-name css/column-parted)
                    :style $ {} $ :padding 16
                  a $ {}
                    :href |https://repo.cirru.org/hovenia-editor/?port=6011
                    :inner-text "|Hovenia Editor"
                    :class-name css/link
                    :style $ {} $ :color (hsl 200 40 50)
                    :target |_blank
          :schema $ quote $ Fn app.client-updater/States (List app.bookmark/%bookmark) (-> respo.schema/Component) (:features :io :state)
        'css-search $ %{} 'CodeEntry
          :code $ quote $ defstyle css-search
            {} $ |$0 $ {} (:height |100%) (:padding "|40px 16px 0 16px")
          :schema $ quote String
        'initial-state $ %{} 'CodeEntry
          :code $ quote $ def initial-state (SearchState :query | :selection 0 :mode :def)
          :schema $ quote SearchState
        'on-input $ %{} 'CodeEntry
          :code $ quote $ defn on-input (state cursor)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                -> state
                  assoc :query $ decode-map-as (:value e) 'String
                  assoc :selection 0
          :schema $ quote $ Fn SearchState (List respo.schema/CoordKey) (-> app.client-updater/EventHandler) (:features :io :state)
        'on-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-keydown (state candidates cursor)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              let
                  keyboard $ js-ffi.browser/keyboard-event-host $ :original-event e
                  code $ .-key-code keyboard
                cond
                    = keycode/enter code
                    match
                      get candidates $ search-selection state
                      (:some selected-target)
                        do
                          if (.-shift-key? keyboard)
                            d! $ app.schema/DispatchOp :analyze/use-import-def selected-target
                            d! $ app.schema/DispatchOp :writer/select selected-target
                          app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire initial-state
                      (:none) &unit
                  (= keycode/up code)
                    do (.prevent-default! keyboard)
                      when
                        > (search-selection state) 0
                        app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                          assoc state :selection $ dec $ search-selection state
                  (= keycode/escape code)
                    do
                      d! $ app.updater.router/route-op $ app.updater.router/Route :editor
                      app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire initial-state
                  (= keycode/down code)
                    do (.prevent-default! keyboard)
                      when
                        < (search-selection state)
                          dec $ .len candidates
                        app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                          assoc state :selection $ inc $ search-selection state
                  (and (.-meta-key? keyboard) (= keycode/b code))
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire
                      assoc state :mode $ if
                        = (:mode state) :ns
                        , :def :ns
                  true $ on-window-keydown keyboard d!
              , &unit
          :schema $ quote $ Fn SearchState (List app.bookmark/%bookmark) (List respo.schema/CoordKey) (-> app.client-updater/EventHandler) (:features :io :js-ffi :state)
        'on-select $ %{} 'CodeEntry
          :code $ quote $ defn on-select (bookmark cursor)
            fn (e d!)
              fn-type $ Fn respo.schema/RespoEvent
                Fn *dispatch-op (-> Unit) (:features :io :state)
                -> Unit
              d! $ app.schema/DispatchOp :writer/select bookmark
              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ app.schema/struct->wire initial-state
          :schema $ quote $ Fn app.bookmark/%bookmark (List respo.schema/CoordKey) (-> app.client-updater/EventHandler) (:features :io :state)
        'query-length $ %{} 'CodeEntry
          :code $ quote $ defn query-length (bookmark)
            match bookmark
              (:def ns' def' f) (count def')
              (:ns ns' f) (count ns')
          :schema $ quote $ Fn app.bookmark/%bookmark (-> Number)
        'search-candidates $ %{} 'CodeEntry
          :code $ quote $ defn search-candidates (bookmarks query mode)
            let
                queries $ map (split query "| ")
                  fn (part) (trim part)
                compare-candidates $ fn (a b)
                  fn-type $ Fn app.bookmark/%bookmark app.bookmark/%bookmark $ -> Number
                  if (blank? query)
                    &compare (bookmark->str a) (bookmark->str b)
                    &compare (query-length a) (query-length b)
              -> bookmarks
                filter $ fn (bookmark)
                  fn-type $ Fn app.bookmark/%bookmark $ -> Bool
                  match bookmark
                    (:def namespace name focus)
                      and (= mode :def)
                        every? queries $ fn (part) (includes? name part)
                    (:ns namespace focus)
                      and (= mode :ns)
                        every? queries $ fn (part) (includes? namespace part)
                sort compare-candidates
          :schema $ quote $ Fn (List app.bookmark/%bookmark) String Tag
            -> $ List app.bookmark/%bookmark
          :tests $ [] $ %{} 'TestEntry (:name |typed-candidates-and-legacy-state)
            :code $ quote $ let
                keep $ app.bookmark/%bookmark :def |demo.main |keep $ []
                keeper $ app.bookmark/%bookmark :def |other.main |keeper $ []
                unicode $ app.bookmark/%bookmark :def |demo.main "|中文🐈" $ []
                namespace $ app.bookmark/%bookmark :ns |demo.main $ []
                candidates $ [] keeper namespace unicode keep
              assert= ([] keep keeper) (search-candidates candidates |keep :def)
              assert= ([] keep keeper) (search-candidates candidates "|ke ep" :def)
              assert= ([] unicode) (search-candidates candidates "|中文🐈" :def)
              assert= ([] namespace) (search-candidates candidates |main :ns)
              assert= ([]) (search-candidates candidates |missing :def)
              assert= ([] keep unicode keeper) (search-candidates candidates | :def)
              assert= ([] namespace) (search-candidates candidates | :ns)
              let
                  restored $ respo.core/pick-state
                    {} $ :data $ {} (:query "|中文🐈") (:selection 2) (:mode :ns)
                    , 'app.comp.search/SearchState initial-state
                assert= "|中文🐈" $ :query restored
                assert= 2 $ search-selection restored
                assert= :ns $ :mode restored
            :tags $ #{} :unit
        'search-selection $ %{} 'CodeEntry
          :code $ quote $ defn search-selection (state) (:selection state)
          :schema $ quote $ Fn SearchState (-> Number)
        'style-body $ %{} 'CodeEntry
          :code $ quote $ defstyle style-body
            {} $ |& $ {} (:overflow :auto) (:padding-bottom 80)
          :schema $ quote String
        'style-candidate $ %{} 'CodeEntry
          :code $ quote $ defstyle style-candidate
            {} $ |& $ {} (:padding "|0 8px")
              :color $ hsl 0 0 100 0.6
              :cursor :pointer
          :schema $ quote String
        'style-candidate-ns $ %{} 'CodeEntry
          :code $ quote $ defstyle style-candidate-ns
            {} $ |& $ {} (:font-size 12)
              :color $ hsl 0 0 40
          :schema $ quote String
        'style-highlight $ %{} 'CodeEntry
          :code $ quote $ defstyle style-highlight
            {} $ |& $ {} (:color :white) (:opacity 1)
          :schema $ quote String
        'style-last-piece $ %{} 'CodeEntry
          :code $ quote $ defstyle style-last-piece
            {} $ |& $ {}
              :color $ hsl 0 0 80
          :schema $ quote String
        'style-use-ns $ %{} 'CodeEntry
          :code $ quote $ defstyle style-use-ns
            {}
              |& $ {} (:opacity 0) (:color :white) (:font-size 12)
              (str |. style-candidate "|:hover &")
                {} $ :opacity 0.4
              (str |. style-candidate "| &:hover")
                {} $ :opacity 0.8
              (str |. style-candidate "| &:active")
                {} (:opacity 1) (:transform "|scale(1.02)")
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.search $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp list-> <> span div input a
          respo.comp.space :refer $ space-x space-y
          respo.css :refer $ defstyle
          app.polyfill :refer $ text-width*
          app.keycode :as keycode
          app.client-util :as util
          app.style :as style
          app.util.shortcuts :refer $ on-window-keydown
          app.util.dom :refer $ prevent-default!
          app.schema :as app-schema
    'app.comp.theme-menu $ %{} 'FileEntry
      :defs $ {}
        'comp-theme-menu $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-theme-menu (states theme)
            let
                cursor $ decode-map-as
                  .unwrap-or (app.schema/map-field states :cursor) ([])
                  List respo.schema/CoordKey
                raw-state $ .unwrap-or (app.schema/map-field states :data) false
                state $ match (app.schema/optional-legacy-value raw-state)
                  (:none) false
                  (:some present) (decode-map-as present Bool)
                label $ match theme
                  (:some name) (str name)
                  (:none) "|no theme"
              div
                {}
                  :class-name $ str-spaced css/font-fancy style-theme-menu
                  :on-click $ fn (_event dispatch!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :state
                    app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor $ not state
                    , &unit
                <> label
                if state
                  respo.core/keyed->
                    {} (:class-name style-menu)
                      :on-click $ fn (_event _dispatch!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn *dispatch-op (-> Unit) (:features :io :state)
                          -> Unit
                          :features :io :state
                        , &unit
                    map theme-list $ fn (name)
                      fn-type $ Fn Tag $ -> respo.schema/ChildPair
                      respo.schema/ChildPair :key name :node $ Some $ respo.schema/RenderNode :element
                        div
                          {}
                            :style $ if
                              = theme $ Some name
                              {} $ :color :white
                              {}
                            :class-name style-menu-item
                            :on-click $ fn (_event dispatch!)
                              fn-type $ Fn respo.schema/RespoEvent
                                Fn *dispatch-op (-> Unit) (:features :io :state)
                                -> Unit
                                :features :io :state
                              dispatch! $ app.schema/DispatchOp :user/change-theme name
                              app.client-updater/dispatch-ui! $ app.client-updater/UiStateOp :states cursor false
                              , &unit
                          <> $ str name
                  span $ {}
          :schema $ quote $ Fn app.client-updater/States (Option Tag) (-> respo.schema/Component) (:features :io :state)
        'read-theme $ %{} 'CodeEntry
          :code $ quote $ defn read-theme (raw)
            match (try-decode-map-as raw Tag)
              (:ok t) (Some t)
              (:err _e)
                match
                  try-decode-map-as raw $ Option Tag
                  (:ok opt) opt
                  (:err _e2) None
          :schema $ quote $ Fn Raw
            -> $ Option Tag
            :generics Raw
        'style-menu $ %{} 'CodeEntry
          :code $ quote $ defstyle style-menu
            {} $ |& $ {} (:position :absolute) (:bottom |100%) (:right 0) (:background-color :black)
              :border $ str "|1px solid " $ hsl 0 0 100 0.2
          :schema $ quote String
        'style-menu-item $ %{} 'CodeEntry
          :code $ quote $ defstyle style-menu-item
            {} $ |& $ {}
              :color $ hsl 0 0 70
              :padding "|0 8px"
          :schema $ quote String
        'style-theme-menu $ %{} 'CodeEntry
          :code $ quote $ defstyle style-theme-menu
            {} $ |& $ {} (:position :relative) (:width 60)
              :color $ hsl 0 0 80 0.4
              :cursor :pointer
              :display :inline-block
          :schema $ quote String
        'theme-list $ %{} 'CodeEntry
          :code $ quote $ def theme-list ([] :star-trail :beginner :curves)
          :schema $ quote $ List Tag
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.theme-menu $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo-ui.css :as css
          respo.core :refer $ defcomp >> list-> <> span div pre input button a
          respo.comp.inspect :refer $ comp-inspect
          respo.comp.space :refer $ space-x space-y
          app.style :as style
          respo.css :refer $ defstyle
          app.schema :as app-schema
    'app.comp.watching $ %{} 'FileEntry
      :defs $ {}
        'comp-watching $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-watching (states frame theme)
            match frame
              (:none)
                div
                  {} $ :style style-container
                  <> "|Session is missing!"
              (:some data)
                div ({}) (comp-watching-frame states data theme)
          :schema $ quote $ Fn app.client-updater/States
            Option $ Map Tag app.schema/WireValue
            Option Tag
            -> respo.schema/Component
            :features :io :state
            :open :decode
        'comp-watching-frame $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-watching-frame (states frame theme)
            let
                self? $ decode-map-as
                  .unwrap-or (get frame :self?) false
                  , 'Bool
                working? $ decode-map-as
                  .unwrap-or (get frame :working?) false
                  , 'Bool
                member $ decode-map-as
                  .unwrap-or (get frame :member) ({})
                  Map Tag app.schema/WireValue
                member-name $ .unwrap-or
                  app.schema/read-optional-text $ get member :nickname
                  , |Someone
                bookmark $ app.bookmark/read-optional-bookmark $ .unwrap-or (get frame :bookmark) None
                entry $ app.schema/read-optional-code-entry $ .unwrap-or (get frame :expr) None
                focus $ decode-map-as
                  .unwrap-or (get frame :focus) ([])
                  List String
              if self?
                div
                  {} $ :style style-container
                  <> "|Watching at yourself :)" style-title
                div
                  {} (:class-name css/column) (:style style-container)
                  if working?
                    match bookmark
                      (:some selected)
                        match entry
                          (:some selected-entry)
                            watched-entry states selected selected-entry focus $ .unwrap-or theme :star-trail
                          (:none)
                            span $ {} $ :inner-text "|The selected source entry no longer exists."
                      (:none)
                        span $ {} $ :inner-text "|No source entry is selected."
                    span $ {}
                  space-y 16
                  div ({}) (<> "|Watching mode" style-tip) (space-x 16) (<> member-name) (space-x 16)
                    <> $ match bookmark
                      (:some selected) (app.bookmark/preview selected)
                      (:none) |
                    space-x 16
                    comp-theme-menu (>> states :theme) theme
          :schema $ quote $ Fn app.client-updater/States (Map Tag app.schema/WireValue) (Option Tag) (-> respo.schema/Component) (:features :io :state) (:open :decode)
        'read-watching-frame $ %{} 'CodeEntry
          :code $ quote $ defn read-watching-frame (raw)
            match
              try-decode-map-as raw $ Map Tag app.schema/WireValue
              (:ok m) (Some m)
              (:err _e)
                match
                  try-decode-map-as raw $ Option $ Map Tag app.schema/WireValue
                  (:ok opt) opt
                  (:err _e2) None
          :schema $ quote $ Fn Raw
            -> $ Option $ Map Tag app.schema/WireValue
            :generics Raw
        'style-container $ %{} 'CodeEntry
          :code $ quote $ def style-container
            {} $ :padding "|40px 16px 0 16px"
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-tip $ %{} 'CodeEntry
          :code $ quote $ def style-tip
            {} (:font-family "|Josefin Sans")
              :background-color $ hsl 0 0 100 0.3
              :border-radius |4px
              :padding "|4px 8px"
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-title $ %{} 'CodeEntry
          :code $ quote $ def style-title
            {} $ :font-family "|Josefin Sans"
          :schema $ quote $ Map Tag respo.schema/CssValue
        'watched-entry $ %{} 'CodeEntry
          :code $ quote $ defn watched-entry (states bookmark entry focus theme)
            div
              {} (:class-name css/flex)
                :style $ {} $ :overflow :auto
              comp-doc (>> states :doc) entry bookmark
              match
                app.schema/read-node $ :code entry
                (app.schema/CirruExprShape expr)
                  div ({})
                    comp-expr
                      >> states $ app.bookmark/preview bookmark
                      , expr focus ([]) (#{}) false :inline true false theme 0
                (app.schema/CirruLeafShape leaf)
                  span $ {} $ :inner-text (:text leaf)
          :schema $ quote $ Fn app.client-updater/States app.bookmark/%bookmark app.schema/CodeEntry (List String) Tag (-> respo.schema/Element) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.watching $ :require
          respo.util.format :refer $ hsl
          respo.core :refer $ defcomp >> <> span div input pre a
          respo.comp.space :refer $ space-x space-y
          app.comp.expr :refer $ comp-expr
          app.comp.page-editor :refer $ comp-doc
          app.comp.theme-menu :refer $ comp-theme-menu
          respo-ui.css :as css
          app.bookmark :as bookmark
          app.schema :as app-schema
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'SiteConfig $ %{} 'CodeEntry
          :code $ quote $ defstruct SiteConfig
            :port $ Option Number
            :title String
            :icon String
            :theme String
            :storage-key String
            :storage-file String
          :schema $ quote StructDef
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            SiteConfig :port None :title "|Calcit Editor" :icon |https://cdn.tiye.me/logo/cirru.png :theme |#eeeeff :storage-key |calcit-storage :storage-file |calcit.cirru
          :schema $ quote SiteConfig
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config $ :require (app.schema :as schema)
    'app.keycode $ %{} 'FileEntry
      :defs $ {}
        'b $ %{} 'CodeEntry
          :code $ quote $ def b 66
          :schema $ quote Number
        'backspace $ %{} 'CodeEntry
          :code $ quote $ def backspace 8
          :schema $ quote Number
        'c $ %{} 'CodeEntry
          :code $ quote $ def c 67
          :schema $ quote Number
        'd $ %{} 'CodeEntry
          :code $ quote $ def d 68
          :schema $ quote Number
        'down $ %{} 'CodeEntry
          :code $ quote $ def down 40
          :schema $ quote Number
        'e $ %{} 'CodeEntry
          :code $ quote $ def e 69
          :schema $ quote Number
        'enter $ %{} 'CodeEntry
          :code $ quote $ def enter 13
          :schema $ quote Number
        'escape $ %{} 'CodeEntry
          :code $ quote $ def escape 27
          :schema $ quote Number
        'f $ %{} 'CodeEntry
          :code $ quote $ def f 70
          :schema $ quote Number
        'i $ %{} 'CodeEntry
          :code $ quote $ def i 73
          :schema $ quote Number
        'j $ %{} 'CodeEntry
          :code $ quote $ def j 74
          :schema $ quote Number
        'k $ %{} 'CodeEntry
          :code $ quote $ def k 75
          :schema $ quote Number
        'left $ %{} 'CodeEntry
          :code $ quote $ def left 37
          :schema $ quote Number
        'num-4 $ %{} 'CodeEntry
          :code $ quote $ def num-4 52
          :schema $ quote Number
        'o $ %{} 'CodeEntry
          :code $ quote $ def o 79
          :schema $ quote Number
        'p $ %{} 'CodeEntry
          :code $ quote $ def p 80
          :schema $ quote Number
        'period $ %{} 'CodeEntry
          :code $ quote $ def period 190
          :schema $ quote Number
        'right $ %{} 'CodeEntry
          :code $ quote $ def right 39
          :schema $ quote Number
        's $ %{} 'CodeEntry
          :code $ quote $ def s 83
          :schema $ quote Number
        'slash $ %{} 'CodeEntry
          :code $ quote $ def slash 191
          :schema $ quote Number
        'space $ %{} 'CodeEntry
          :code $ quote $ def space 32
          :schema $ quote Number
        'tab $ %{} 'CodeEntry
          :code $ quote $ def tab 9
          :schema $ quote Number
        'up $ %{} 'CodeEntry
          :code $ quote $ def up 38
          :schema $ quote Number
        'v $ %{} 'CodeEntry
          :code $ quote $ def v 86
          :schema $ quote Number
        'x $ %{} 'CodeEntry
          :code $ quote $ def x 88
          :schema $ quote Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.keycode
    'app.polyfill $ %{} 'FileEntry
      :defs $ {}
        'CanvasContextHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasContextHost (:font 'String)
            .measure-text $ Fn app.polyfill/CanvasContextHost String $ -> app.polyfill/TextMetricsHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :measure-text |measureText
            :writable $ #{} :font
          :schema $ quote Trait
        'CanvasHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CanvasHost
            .get-context $ Fn app.polyfill/CanvasHost String $ -> app.polyfill/CanvasContextHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :get-context |getContext
          :schema $ quote Trait
        'PolyfillDocumentHost $ %{} 'CodeEntry
          :code $ quote $ deftrait PolyfillDocumentHost
            .create-element $ Fn app.polyfill/PolyfillDocumentHost String $ -> app.polyfill/CanvasHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :create-element |createElement
          :schema $ quote Trait
        'TextMetricsHost $ %{} 'CodeEntry
          :code $ quote $ deftrait TextMetricsHost (:width 'Number)
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'ctx $ %{} 'CodeEntry
          :code $ quote $ defn ctx ()
            let
                document $ js-cast js/document 'app.polyfill/PolyfillDocumentHost
                canvas $ .create-element document |canvas
              .get-context canvas |2d
          :schema $ quote $ Fn (-> CanvasContextHost) (:features :js-ffi)
        'text-width* $ %{} 'CodeEntry
          :code $ quote $ defn text-width* (content font-size font-family)
            let
                context $ ctx
              calcit.js/set! (.-font context) (str font-size "|px " font-family)
              let
                  metrics $ .measure-text context content
                metrics :width
          :schema $ quote $ Fn String Number String (-> Number) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.polyfill
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'BookmarkTarget $ %{} 'CodeEntry
          :code $ quote $ defenum BookmarkTarget (:ns String) (:def String String) (:entry String)
          :schema $ quote EnumDef
        'CirruExpr $ %{} 'CodeEntry
          :code $ quote $ def CirruExpr CirruExprShape
          :schema $ quote StructDef
        'CirruExprMethods $ %{} 'CodeEntry
          :code $ quote $ defimpl CirruExprShape app.schema/CirruExprTrait
            .get $ fn (self p)
              fn-type $ Fn CirruExprShape String $ -> (Option app.schema/CirruNode)
              get (:data self) p
            .get-in $ fn (self pp)
              fn-type $ Fn CirruExprShape (List String)
                -> $ Option app.schema/CirruNode
              node-at-path self pp
            .nth $ fn (self idx)
              fn-type $ Fn CirruExprShape Number $ -> (Option app.schema/CirruNode)
              match
                bisection/key-nth (:data self) idx
                (:some k)
                  get (:data self) k
                (:none) None
            .append $ fn (self x)
              fn-type $ Fn CirruExprShape app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-append d x
            .prepend $ fn (self x)
              fn-type $ Fn CirruExprShape app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-prepend d x
            .replace $ fn (self p x)
              fn-type $ Fn CirruExprShape String app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                assoc d p x
            .replace-nth $ fn (self idx x)
              fn-type $ Fn CirruExprShape Number app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-nth d idx x
            .update-last $ fn (self f)
              fn-type $ Fn CirruExprShape
                Fn app.schema/CirruNode $ -> app.schema/CirruNode
                -> CirruExprShape
              match
                last $ sort
                  .to-list $ keys $ :data self
                  , &compare
                (:some k) (update-expr-data-at self k f)
                (:none) (raise "|Cannot update-last on empty expression")
            .update-nth $ fn (self idx f)
              fn-type $ Fn CirruExprShape Number
                Fn app.schema/CirruNode $ -> app.schema/CirruNode
                -> CirruExprShape
              match
                bisection/key-nth (:data self) idx
                (:some k) (update-expr-data-at self k f)
                (:none)
                  raise $ str "|Missing nth key in expression: " idx
            .update $ fn (self p f)
              fn-type $ Fn CirruExprShape String
                Fn app.schema/CirruNode $ -> app.schema/CirruNode
                -> CirruExprShape
              update-expr-data-at self p f
            .assoc-before $ fn (self p x)
              fn-type $ Fn CirruExprShape String app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-before d p x
            .assoc-before-nth $ fn (self idx x)
              fn-type $ Fn CirruExprShape Number app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-before-nth d idx x
            .asspc-after $ fn (self p x)
              fn-type $ Fn CirruExprShape String app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-after d p x
            .asspc-after-nth $ fn (self idx x)
              fn-type $ Fn CirruExprShape Number app.schema/CirruNode $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                bisection/assoc-after-nth d idx x
            .dissoc $ fn (self p)
              fn-type $ Fn CirruExprShape String $ -> CirruExprShape
              update-expr-data self $ fn (d)
                fn-type $ Fn (Map String app.schema/CirruNode)
                  -> $ Map String app.schema/CirruNode
                dissoc d p
            .dissoc-nth $ fn (self idx)
              fn-type $ Fn CirruExprShape Number $ -> CirruExprShape
              match
                bisection/key-nth (:data self) idx
                (:some k)
                  update-expr-data self $ fn (d)
                    fn-type $ Fn (Map String app.schema/CirruNode)
                      -> $ Map String app.schema/CirruNode
                    dissoc d k
                (:none)
                  raise $ str "|Missing nth key in expression: " idx
            .assoc-in $ fn (self pp x)
              fn-type $ Fn CirruExprShape (List String) app.schema/CirruNode $ -> CirruExprShape
              assoc-node-path self pp x
            .append-in $ fn (self pp x)
              fn-type $ Fn CirruExprShape (List String) app.schema/CirruNode $ -> CirruExprShape
              append-node-path self pp x
            .find-with-base $ fn (self x pp)
              fn-type $ Fn CirruExprShape app.schema/CirruNode (List String)
                -> $ Option $ List String
              find-node-path self x pp None
            .find $ fn (self x)
              fn-type $ Fn CirruExprShape app.schema/CirruNode $ ->
                Option $ List String
              find-node-path self x ([]) None
            .find-before-with-base $ fn (self x follow pp)
              fn-type $ Fn CirruExprShape app.schema/CirruNode String (List String)
                -> $ Option $ List String
              find-node-path self x pp $ Some follow
            .find-before $ fn (self x follow)
              fn-type $ Fn CirruExprShape app.schema/CirruNode String $ ->
                Option $ List String
              find-node-path self x ([]) (Some follow)
            .= $ fn (self x)
              fn-type $ Fn CirruExprShape app.schema/CirruNode $ -> Bool
              cirru-node-equal? self x
            .dispatch $ fn (self commands)
              fn-type $ Fn CirruExprShape (List NodeCommand) (-> app.schema/CirruNode)
              dispatch-node-commands self commands
            .compact $ fn (self)
              fn-type $ Fn CirruExprShape $ -> (List CirruSyntax)
              expr->syntax self
            .cirru-kind $ fn (_self)
              fn-type $ Fn CirruExprShape $ -> Tag
              , :expr
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |nested-edit-query-and-commands)
            :code $ quote $ let
                keep $ %{} CirruLeaf (:at 1) (:by |author) (:text |keep)
                inside $ %{} CirruLeaf (:at 2) (:by |author) (:text |inside)
                tail $ %{} CirruLeaf (:at 3) (:by |other) (:text |tail)
                nested $ %{} CirruExpr (:at 2) (:by |author)
                  :data $ {} $ |c inside
                root $ %{} CirruExpr (:at 1) (:by |author)
                  :data $ {} (|a keep) (|b nested)
              assert= (Some keep) (.get root |a)
              assert= (Some keep) (.nth root 0)
              assert= (Some inside)
                .get-in root $ [] |b |c
              assert= (Some root)
                .get-in root $ []
              assert= None $ .get-in root $ [] |a |missing
              assert=
                [] |keep ([] |inside) |tail
                node->syntax $ .append root tail
              assert=
                [] |tail |keep $ [] |inside
                node->syntax $ .prepend root tail
              assert=
                [] |keep $ [] |tail
                node->syntax $ .assoc-in root ([] |b |c) tail
              assert=
                [] |keep $ [] |inside |tail
                node->syntax $ .append-in root ([] |b |c) tail
              assert=
                Some $ [] |b |c
                .find root inside
              assert= None $ .find root tail
              assert=
                [] |keep $ [] |inside |tail
                node->syntax $ .dispatch root $ [] (NodeCommand :update |b) (NodeCommand :append tail)
              assert=
                [] |keep $ [] |inside |tail
                node->syntax $ dispatch-node-commands root $ [] (NodeCommand :update-nth 1) (NodeCommand :append tail)
              assert=
                [] |keep $ [] |inside |tail
                node->syntax $ dispatch-node-commands root $ [] (NodeCommand :update-last) (NodeCommand :append tail)
              assert= |tail $ node->syntax $ dispatch-node-commands root
                [] $ NodeCommand :replace tail
              assert=
                [] $ [] |inside
                node->syntax $ dispatch-node-commands root $ [] (NodeCommand :dissoc |a)
              assert=
                [] |tail $ [] |inside
                node->syntax $ dispatch-node-commands root $ [] (NodeCommand :assoc |a tail)
              assert=
                [] |tail |keep $ [] |inside
                node->syntax $ dispatch-node-commands root $ [] (NodeCommand :prepend tail)
              assert= true $ cirru-node-equal? root $ syntax->node
                [] |keep $ [] |inside
                , |other-author 99
              assert=
                [] |keep $ [] |inside
                node->syntax $ app.util/cirru->tree
                  [] |keep $ [] |inside
                  , |author 1
              assert=
                Some $ [] |a
                .find-before
                  %{} CirruExpr (:at 1) (:by |author)
                    :data $ {} (|a keep) (|b tail)
                  , keep |tail
              assert= ([] |keep |tail)
                node->syntax $ .update-last root $ fn (_child)
                  fn-type $ Fn app.schema/CirruNode $ -> app.schema/CirruNode
                  do tail
            :tags $ #{} :unit
        'CirruExprShape $ %{} 'CodeEntry
          :code $ quote $ defstruct :Expr (:by String) (:at Number)
            :data $ Map String app.schema/CirruNode
            :impls app.schema/CirruExprTrait
          :schema $ quote StructDef
        'CirruExprTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait CirruExprTrait
            .get $ Fn app.schema/CirruExprShape String $ -> (Option app.schema/CirruNode)
            .get-in $ Fn app.schema/CirruExprShape (List String)
              -> $ Option app.schema/CirruNode
            .nth $ Fn app.schema/CirruExprShape Number $ -> (Option app.schema/CirruNode)
            .append $ Fn app.schema/CirruExprShape app.schema/CirruNode $ -> app.schema/CirruExprShape
            .prepend $ Fn app.schema/CirruExprShape app.schema/CirruNode $ -> app.schema/CirruExprShape
            .replace $ Fn app.schema/CirruExprShape String app.schema/CirruNode $ -> app.schema/CirruExprShape
            .replace-nth $ Fn app.schema/CirruExprShape Number app.schema/CirruNode $ -> app.schema/CirruExprShape
            .update-last $ Fn app.schema/CirruExprShape
              Fn app.schema/CirruNode $ -> app.schema/CirruNode
              -> app.schema/CirruExprShape
            .update-nth $ Fn app.schema/CirruExprShape Number
              Fn app.schema/CirruNode $ -> app.schema/CirruNode
              -> app.schema/CirruExprShape
            .update $ Fn app.schema/CirruExprShape String
              Fn app.schema/CirruNode $ -> app.schema/CirruNode
              -> app.schema/CirruExprShape
            .assoc-before $ Fn app.schema/CirruExprShape String app.schema/CirruNode $ -> app.schema/CirruExprShape
            .assoc-before-nth $ Fn app.schema/CirruExprShape Number app.schema/CirruNode $ -> app.schema/CirruExprShape
            .asspc-after $ Fn app.schema/CirruExprShape String app.schema/CirruNode $ -> app.schema/CirruExprShape
            .asspc-after-nth $ Fn app.schema/CirruExprShape Number app.schema/CirruNode $ -> app.schema/CirruExprShape
            .dissoc $ Fn app.schema/CirruExprShape String $ -> app.schema/CirruExprShape
            .dissoc-nth $ Fn app.schema/CirruExprShape Number $ -> app.schema/CirruExprShape
            .assoc-in $ Fn app.schema/CirruExprShape (List String) app.schema/CirruNode $ -> app.schema/CirruExprShape
            .append-in $ Fn app.schema/CirruExprShape (List String) app.schema/CirruNode $ -> app.schema/CirruExprShape
            .find-with-base $ Fn app.schema/CirruExprShape app.schema/CirruNode (List String)
              -> $ Option $ List String
            .find $ Fn app.schema/CirruExprShape app.schema/CirruNode $ ->
              Option $ List String
            .find-before-with-base $ Fn app.schema/CirruExprShape app.schema/CirruNode String (List String)
              -> $ Option $ List String
            .find-before $ Fn app.schema/CirruExprShape app.schema/CirruNode String $ ->
              Option $ List String
            .= $ Fn app.schema/CirruExprShape app.schema/CirruNode $ -> Bool
            .dispatch $ Fn app.schema/CirruExprShape (List app.schema/NodeCommand) (-> app.schema/CirruNode)
            .compact $ Fn app.schema/CirruExprShape $ -> (List app.schema/CirruSyntax)
            .cirru-kind $ Fn app.schema/CirruExprShape $ -> Tag
          :schema $ quote Trait
        'CirruLeaf $ %{} 'CodeEntry
          :code $ quote $ def CirruLeaf CirruLeafShape
          :schema $ quote StructDef
        'CirruLeafMethods $ %{} 'CodeEntry
          :code $ quote $ defimpl CirruLeafShape app.schema/CirruLeafTrait
            .= $ fn (self x)
              fn-type $ Fn CirruLeafShape app.schema/CirruNode $ -> Bool
              match x
                (app.schema/CirruLeafShape other)
                  = (:text self) (:text other)
                (app.schema/CirruExprShape _other) false
            .cirru-kind $ fn (_self)
              fn-type $ Fn CirruLeafShape $ -> Tag
              , :leaf
          :schema $ quote Impl
          :tests $ [] $ %{} 'TestEntry (:name |typed-node-equality-and-origin)
            :code $ quote $ let
                first-leaf $ CirruLeafShape :at 1 :by |one :text |keep
                same-text $ CirruLeafShape :at 2 :by |other :text |keep
                different $ CirruLeafShape :at 1 :by |one :text |other
                expr $ CirruExprShape :at 1 :by |one :data $ {}
              assert= true $ .= first-leaf same-text
              assert= false $ .= first-leaf different
              assert= false $ .= first-leaf expr
              assert= :leaf $ .cirru-kind first-leaf
              assert= true $ app.client-util/leaf? first-leaf
              assert= false $ app.client-util/leaf? |keep
            :tags $ #{} :unit
        'CirruLeafShape $ %{} 'CodeEntry
          :code $ quote $ defstruct :Leaf (:at Number) (:by String) (:text String) (:impls app.schema/CirruLeafTrait)
          :schema $ quote StructDef
        'CirruLeafTrait $ %{} 'CodeEntry
          :code $ quote $ deftrait CirruLeafTrait
            .= $ Fn app.schema/CirruLeafShape app.schema/CirruNode $ -> Bool
            .cirru-kind $ Fn app.schema/CirruLeafShape $ -> Tag
          :schema $ quote Trait
        'CirruNode $ %{} 'CodeEntry
          :code $ quote $ defunion CirruNode app.schema/CirruLeafShape app.schema/CirruExprShape
          :schema $ quote UnionDef
        'CirruSyntax $ %{} 'CodeEntry
          :code $ quote $ defunion CirruSyntax String (List app.schema/CirruSyntax)
          :schema $ quote UnionDef
        'CodeEntry $ %{} 'CodeEntry
          :doc "|Internal editable entry. source-entry retains the complete official CLI entry view through moves and copies; None denotes a newly created entry. It is source data, not nominal identity or authorization."
          :code $ quote $ def CodeEntry
            defstruct :CodeEntry (:doc String) (:code app.schema/CirruNode)
              :examples $ List app.schema/WireValue
              :source-entry $ Option String
          :schema $ quote StructDef
        'DefaultConfigValue $ %{} 'CodeEntry
          :code $ quote $ defunion DefaultConfigValue Number String (List String)
          :schema $ quote UnionDef
        'DependencyKey $ %{} 'CodeEntry
          :code $ quote $ defenum DependencyKey (:def String String) (:reference String String)
          :schema $ quote EnumDef
        'DispatchOp $ %{} 'CodeEntry
          :doc "|Framework slot representative for the legacy enum dispatch boundary. This sentinel is never sent."
          :code $ quote $ defenum DispatchOp (:session/connect) (:session/disconnect) (:session/select-ns app.schema/WireValue) (:user/nickname String)
            :user/log-in $ List String
            :user/sign-up $ List String
            :user/log-out
            :user/change-theme Tag
            :router/change app.schema/WireValue
            :writer/edit app.schema/WireValue
            :writer/edit-ns
            :writer/select app.schema/WireValue
            :writer/point-to app.schema/WireValue
            :writer/focus $ List String
            :writer/go-up
            :writer/go-down app.schema/WireValue
            :writer/go-left
            :writer/go-right
            :writer/remove-idx Number
            :writer/paste app.schema/WireValue
            :writer/save-files $ Option String
            :writer/collapse Number
            :writer/move-next
            :writer/move-previous
            :writer/move-order $ Map Tag Number
            :writer/finish
            :writer/draft-ns app.schema/WireValue
            :writer/hide-peek app.schema/WireValue
            :writer/picker-mode
            :writer/pick-node app.schema/WireValue
            :writer/doc-set app.schema/WireValue String
            :ir/add-ns app.schema/WireValue
            :ir/add-def app.schema/WireValue
            :ir/remove-def app.schema/WireValue
            :ir/remove-ns app.schema/WireValue
            :ir/prepend-leaf app.schema/WireValue
            :ir/append-leaf app.schema/WireValue
            :ir/delete-node app.schema/WireValue
            :ir/leaf-after app.schema/WireValue
            :ir/leaf-before app.schema/WireValue
            :ir/swap-left
            :ir/expr-before app.schema/WireValue
            :ir/expr-after app.schema/WireValue
            :ir/expr-replace app.schema/WireValue
            :ir/indent
            :ir/unindent
            :ir/unindent-leaf
            :ir/update-leaf app.schema/WireValue
            :ir/duplicate app.schema/WireValue
            :ir/rename app.schema/WireValue
            :ir/cp-ns app.schema/WireValue
            :ir/mv-ns app.schema/WireValue
            :ir/delete-entry app.schema/WireValue
            :ir/reset-files
            :ir/reset-at app.schema/WireValue
            :ir/reset-ns app.schema/WireValue
            :ir/draft-expr app.schema/WireValue
            :ir/replace-file String
            :ir/file-config app.schema/WireValue
            :ir/clone-ns app.schema/WireValue
            :ir/toggle-comment
            :ir/fold-to-end
            :notify/push-message app.schema/WireValue
            :notify/clear app.schema/WireValue
            :notify/broadcast app.schema/WireValue
            :analyze/goto-def app.schema/WireValue
            :analyze/abstract-def app.schema/WireValue
            :analyze/peek-def String
            :analyze/refresh-usages-dict
            :analyze/use-import-def app.schema/WireValue
            :ping
            :configs/update app.schema/WireValue
            :configs/update-entries app.schema/WireValue
            :effect/save-files
            :effect/save-ns String
            :states (List app.schema/WireValue) app.schema/WireValue
            :states-merge (List app.schema/WireValue) app.schema/WireValue $ Map Tag app.schema/WireValue
            :states/clear
            :manual-state/abstract
            :manual-state/draft-box
            :unhandled
          :schema $ quote EnumDef
        'FileEntry $ %{} 'CodeEntry
          :code $ quote $ def FileEntry
            defstruct :FileEntry (:ns app.schema/CodeEntry)
              :defs $ Map String app.schema/CodeEntry
              :source-view $ Option String
          :schema $ quote StructDef
        'GraphItem $ %{} 'CodeEntry
          :code $ quote $ defenum GraphItem (:item app.schema/DependencyKey String)
          :schema $ quote EnumDef
        'NodeCommand $ %{} 'CodeEntry
          :code $ quote $ defenum NodeCommand (:update String) (:update-last) (:update-nth Number) (:replace app.schema/CirruNode) (:dissoc String) (:assoc String app.schema/CirruNode) (:append app.schema/CirruNode) (:prepend app.schema/CirruNode)
          :schema $ quote EnumDef
        'NotificationField $ %{} 'CodeEntry
          :code $ quote $ defunion NotificationField String Number Tag
          :schema $ quote UnionDef
        'RouterPayload $ %{} 'CodeEntry
          :code $ quote $ defenum RouterPayload (:files app.schema/WireValue) (:graph app.schema/WireValue) (:editor app.schema/WireValue) (:profile app.schema/WireValue) (:search app.schema/WireValue) (:watching app.schema/WireValue) (:configs app.schema/WireValue) (:login) (:unknown)
          :schema $ quote EnumDef
        'RouterView $ %{} 'CodeEntry
          :code $ quote $ defenum RouterView (:files) (:graph) (:editor) (:profile) (:search) (:configs) (:watching String) (:login) (:unknown)
          :schema $ quote EnumDef
        'ServerMessage $ %{} 'CodeEntry
          :code $ quote $ defenum ServerMessage
            :snapshot $ Map Tag app.schema/WireValue
          :schema $ quote EnumDef
        'WireValue $ %{} 'CodeEntry
          :code $ quote $ defunion WireValue Bool Number String Tag Symbol app.schema/CirruNode app.schema/CodeEntry app.schema/FileEntry app.schema/DependencyKey app.schema/RouterView app.schema/RouterPayload app.schema/BookmarkTarget app.bookmark/%bookmark (Option app.schema/WireValue) (List app.schema/WireValue) (Set app.schema/WireValue) (Map app.schema/WireValue app.schema/WireValue)
          :schema $ quote UnionDef
        'append-node-path $ %{} 'CodeEntry
          :code $ quote $ defn append-node-path (expr path node)
            match (first path)
              (:none) (raise |Expected-nonempty-node-path)
              (:some key)
                let
                    remaining $ rest path
                  if (empty? remaining)
                    assoc expr :data $ bisection/assoc-append (:data expr) node
                    match
                      get (:data expr) key
                      (:none)
                        raise $ str "|Missing child key: " key
                      (:some child-node)
                        match child-node
                          (app.schema/CirruExprShape child)
                            assoc expr :data $ assoc (:data expr) key $ append-node-path child remaining node
                          (app.schema/CirruLeafShape _leaf) (raise |Expected-expression-child)
          :schema $ quote $ Fn CirruExprShape (List String) CirruNode (-> CirruExprShape)
        'assoc-node-path $ %{} 'CodeEntry
          :code $ quote $ defn assoc-node-path (expr path node)
            match (first path)
              (:none) (raise |Expected-nonempty-node-path)
              (:some key)
                let
                    remaining $ rest path
                  if (empty? remaining)
                    assoc expr :data $ assoc (:data expr) key node
                    match
                      get (:data expr) key
                      (:none)
                        raise $ str "|Missing child key: " key
                      (:some child-node)
                        match child-node
                          (app.schema/CirruExprShape child)
                            assoc expr :data $ assoc (:data expr) key $ assoc-node-path child remaining node
                          (app.schema/CirruLeafShape _leaf) (raise |Expected-expression-child)
          :schema $ quote $ Fn CirruExprShape (List String) CirruNode (-> CirruExprShape)
        'cirru-compact $ %{} 'CodeEntry
          :doc "|a cloned version of tree->cirru to simplify dependency issues"
          :code $ quote $ defn cirru-compact (x) (node->syntax x)
          :schema $ quote $ Fn CirruNode (-> CirruSyntax)
        'cirru-node-equal? $ %{} 'CodeEntry
          :code $ quote $ defn cirru-node-equal? (a b)
            match a
              (app.schema/CirruLeafShape leaf)
                match b
                  (app.schema/CirruLeafShape other)
                    = (:text leaf) (:text other)
                  (app.schema/CirruExprShape _expr) false
              (app.schema/CirruExprShape expr)
                match b
                  (app.schema/CirruLeafShape _leaf) false
                  (app.schema/CirruExprShape other)
                    let
                        self-pairs $ sort
                          &map:to-list $ :data expr
                          fn (p1 p2)
                            fn-type $ Fn (Tuple String CirruNode) (Tuple String CirruNode) (-> Number)
                            &compare (nth p1 0) (nth p2 0)
                        other-pairs $ sort
                          &map:to-list $ :data other
                          fn (p1 p2)
                            fn-type $ Fn (Tuple String CirruNode) (Tuple String CirruNode) (-> Number)
                            &compare (nth p1 0) (nth p2 0)
                      if
                        = (.len self-pairs) (.len other-pairs)
                        loop
                            xs self-pairs
                            ys other-pairs
                          match (first xs)
                            (:none) true
                            (:some x)
                              match (first ys)
                                (:none) false
                                (:some y)
                                  if
                                    cirru-node-equal? (nth x 1) (nth y 1)
                                    recur (rest xs) (rest ys)
                                    , false
                        , false
          :schema $ quote $ Fn CirruNode CirruNode (-> Bool)
        'configs $ %{} 'CodeEntry
          :code $ quote $ def configs
            {} (:port 6001) (:expose-port 6011) (:init-fn |app.main/main!) (:reload-fn |app.main/reload!)
              :modules $ []
              :version |0.0.1
          :schema $ quote $ Map Tag DefaultConfigValue
        'database $ %{} 'CodeEntry
          :code $ quote $ def database
            let
                empty-map $ assert-type ({}) (Map WireValue WireValue)
              ->
                assert-type ({}) (Map Tag WireValue)
                assoc :sessions $ do session empty-map
                assoc :users empty-map
                assoc :package |app
                assoc :files empty-map
                assoc :saved-files empty-map
                assoc :configs empty-map
                assoc :entries empty-map
                assoc :usages-dict empty-map
                assoc :deps-dict empty-map
          :schema $ quote $ Map Tag WireValue
        'dispatch-node-commands $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-node-commands (expr commands)
            match (first commands)
              (:none) (raise |Expected-nonempty-node-commands)
              (:some cmd)
                let
                    more $ rest commands
                  match cmd
                    (:update key)
                      match
                        get (:data expr) key
                        (:none)
                          raise $ str "|Missing child key: " key
                        (:some child-node)
                          match child-node
                            (app.schema/CirruExprShape child)
                              assoc expr :data $ assoc (:data expr) key $ dispatch-node-commands child more
                            (app.schema/CirruLeafShape _leaf) (raise |Expected-expression-child)
                    (:update-last)
                      match
                        last $ sort
                          .to-list $ keys $ :data expr
                          , &compare
                        (:none) (raise |Cannot-update-last-on-empty-expression)
                        (:some key)
                          dispatch-node-commands expr $ prepend more $ NodeCommand :update key
                    (:update-nth idx)
                      match
                        bisection/key-nth (:data expr) idx
                        (:none)
                          raise $ str "|Missing nth key: " idx
                        (:some key)
                          dispatch-node-commands expr $ prepend more $ NodeCommand :update key
                    (:replace node) node
                    (:dissoc key)
                      assoc expr :data $ dissoc (:data expr) key
                    (:assoc key node)
                      assoc expr :data $ assoc (:data expr) key node
                    (:append node)
                      assoc expr :data $ bisection/assoc-append (:data expr) node
                    (:prepend node)
                      assoc expr :data $ bisection/assoc-prepend (:data expr) node
          :schema $ quote $ Fn CirruExprShape (List NodeCommand) (-> CirruNode)
        'expr->syntax $ %{} 'CodeEntry
          :code $ quote $ defn expr->syntax (expr)
            -> (:data expr) &map:to-list
              sort $ fn (p1 p2)
                fn-type $ Fn (Tuple String CirruNode) (Tuple String CirruNode) (-> Number)
                &compare (nth p1 0) (nth p2 0)
              map $ fn (pair)
                fn-type $ Fn (Tuple String CirruNode) (-> CirruSyntax)
                node->syntax $ nth pair 1
          :schema $ quote $ Fn CirruExprShape
            -> $ List CirruSyntax
        'find-node-path $ %{} 'CodeEntry
          :doc "|Search in bisection key order, matching rendering/serialization. Raw Map iteration is unordered and must not define sibling adjacency or which duplicate occurrence is found first."
          :code $ quote $ defn find-node-path (expr target base follow)
            if (cirru-node-equal? expr target) (Some base)
              loop
                  pairs $ sort
                    &map:to-list $ :data expr
                    fn (p1 p2)
                      fn-type $ Fn (Tuple String app.schema/CirruNode) (Tuple String app.schema/CirruNode) (-> Number)
                      &compare (nth p1 0) (nth p2 0)
                match (first pairs)
                  (:none) None
                  (:some pair)
                    let[] (key child) pair $ let
                        followed? $ match follow
                          (:none) true
                          (:some text)
                            match
                              first $ rest pairs
                              (:none) false
                              (:some next-pair)
                                let[] (_key sibling) next-pair $ match sibling
                                  (app.schema/CirruLeafShape leaf)
                                    = text $ :text leaf
                                  (app.schema/CirruExprShape _expr) false
                      if
                        and (cirru-node-equal? child target) followed?
                        Some $ conj base key
                        match child
                          (app.schema/CirruLeafShape _leaf)
                            recur $ rest pairs
                          (app.schema/CirruExprShape nested)
                            match
                              find-node-path nested target (conj base key) follow
                              (:some found) (Some found)
                              (:none)
                                recur $ rest pairs
          :schema $ quote $ Fn CirruExprShape CirruNode (List String) (Option String)
            -> $ Option $ List String
        'internal-entry-fields $ %{} 'CodeEntry
          :code $ quote $ defn internal-entry-fields (raw _expected-name)
            decode-map-as raw $ Map Tag app.schema/WireValue
          :schema $ quote $ Fn Input Tag
            -> $ Map Tag WireValue
            :generics Input
        'map-field $ %{} 'CodeEntry
          :code $ quote $ defn map-field (data key) (get data key)
          :schema $ quote $ Fn (Map K V) K
            -> $ Option V
            :generics K V
        'node->syntax $ %{} 'CodeEntry
          :doc "|Serialize a fully typed CirruNode recursively in bisection key order. Expr.data is Map<String,CirruNode>; raw legacy Structs must pass read-node before traversal."
          :code $ quote $ defn node->syntax (node)
            match node
              (app.schema/CirruLeafShape leaf) (:text leaf)
              (app.schema/CirruExprShape expr) (expr->syntax expr)
          :schema $ quote $ Fn CirruNode (-> CirruSyntax)
          :tests $ []
            %{} 'TestEntry (:name |ordered-nested-syntax)
              :code $ quote $ let
                  leaf $ %{} CirruLeafShape (:at 1) (:by |author) (:text |keep)
                  nested $ %{} CirruExprShape (:at 2) (:by |other)
                    :data $ {}
                  root $ %{} CirruExprShape (:at 3) (:by |author)
                    :data $ {} (|b nested) (|a leaf)
                assert=
                  [] |keep $ []
                  node->syntax root
                assert=
                  [] |keep $ []
                  cirru-compact root
                assert=
                  [] |keep $ []
                  app.util/tree->cirru root
              :tags $ #{} :unit
            %{} 'TestEntry (:expect-trap |Expected-Cirru-node-Struct) (:name |reject-invalid-legacy-child)
              :code $ quote $ read-node |not-a-cirru-node
              :tags $ #{} :unit
        'node-at-path $ %{} 'CodeEntry
          :code $ quote $ defn node-at-path (node path)
            match (first path)
              (:none) (Some node)
              (:some key)
                match node
                  (app.schema/CirruLeafShape _leaf) None
                  (app.schema/CirruExprShape expr)
                    match
                      get (:data expr) key
                      (:some child)
                        node-at-path child $ rest path
                      (:none) None
          :schema $ quote $ Fn CirruNode (List String)
            -> $ Option CirruNode
        'open-state-fields $ %{} 'CodeEntry
          :code $ quote $ defn open-state-fields (raw)
            match
              try-decode-map-as raw $ Map Tag app.schema/WireValue
              (:ok m) m
              (:err _e)
                assert-type ({}) (Map Tag WireValue)
          :schema $ quote $ Fn Input
            -> $ Map Tag WireValue
            :generics Input
        'optional-legacy-value $ %{} 'CodeEntry
          :code $ quote $ defn optional-legacy-value (raw)
            match
              try-decode-map-as raw $ Option app.schema/WireValue
              (:ok opt)
                match opt
                  (:none) None
                  (:some _inner) (Some raw)
              (:err _e) (Some raw)
          :schema $ quote $ Fn T
            -> $ Option T
            :generics T
          :tests $ []
            %{} 'TestEntry (:name |legacy-nil-and-false)
              :code $ quote $ do
                assert= (Some false) (optional-legacy-value false)
                assert= (Some |value) (optional-legacy-value |value)
            %{} 'TestEntry (:name |none-and-present-values)
              :code $ quote $ do
                assert= None $ optional-legacy-value None
                assert= (Some false) (optional-legacy-value false)
                assert= (Some |value) (optional-legacy-value |value)
              :tags $ #{} :unit
        'page-data $ %{} 'CodeEntry
          :code $ quote $ def page-data
            let
                empty-set $ assert-type (#{}) (Set WireValue)
                empty-map $ assert-type ({}) (Map WireValue WireValue)
                empty-list $ assert-type ([]) (List WireValue)
                files $ ->
                  assert-type ({}) (Map WireValue WireValue)
                  assoc :ns-dict empty-set
                  assoc :defs-dict empty-set
                  assoc :changed-files empty-map
                editor $ ->
                  assert-type ({}) (Map WireValue WireValue)
                  assoc :focus empty-list
                  assoc :others empty-set
                  assoc :expr $ assert-type None $ Option WireValue
              ->
                assert-type ({}) (Map Tag WireValue)
                assoc :files files
                assoc :editor editor
          :schema $ quote $ Map Tag WireValue
        'read-code-entry $ %{} 'CodeEntry
          :code $ quote $ defn read-code-entry (raw)
            match (try-decode-map-as raw CodeEntry)
              (:ok entry) entry
              (:err _e)
                let
                    fields $ internal-entry-fields raw :CodeEntry
                    doc $ match (get fields :doc)
                      (:some v) (decode-map-as v 'String)
                      (:none) (raise |Missing-doc-in-CodeEntry)
                    code $ match (get fields :code)
                      (:some v) (read-node v)
                      (:none) (raise |Missing-code-in-CodeEntry)
                    examples $ match (get fields :examples)
                      (:some ex)
                        decode-map-as ex $ List app.schema/WireValue
                      (:none)
                        assert-type ([]) (List WireValue)
                    source-entry $ match (get fields :source-entry)
                      (:some se) (read-source-option se)
                      (:none) None
                  CodeEntry :doc doc :code code :examples examples :source-entry source-entry
          :schema $ quote $ Fn Raw (-> CodeEntry) (:generics Raw)
        'read-dependency-key $ %{} 'CodeEntry
          :doc "|Read an anonymous dependency key from the editor protocol."
          :code $ quote $ defn read-dependency-key (raw) (decode-map-as raw DependencyKey)
          :schema $ quote $ Fn T (-> DependencyKey) (:generics T)
        'read-dependency-map $ %{} 'CodeEntry
          :code $ quote $ defn read-dependency-map (raw)
            filter-map-kv
              decode-map-as raw $ Map Dynamic $ Set Dynamic
              fn (key links)
                fn-type $ Fn Dynamic (Set Dynamic)
                  -> $ MapEntryDecision DependencyKey $ Set DependencyKey
                  :open :decode
                MapEntryDecision :keep (read-dependency-key key) (.map links read-dependency-key)
          :schema $ quote $ Fn T
            -> $ Map DependencyKey $ Set DependencyKey
            :generics T
            :open :decode
        'read-dependency-set $ %{} 'CodeEntry
          :code $ quote $ defn read-dependency-set (raw)
            decode-map-as raw $ Set DependencyKey
          :schema $ quote $ Fn T
            -> $ Set DependencyKey
            :generics T
        'read-expr $ %{} 'CodeEntry
          :doc "|Recover a checked CirruNode at the raw state boundary, then narrow the existing union to an expression; reject leaves without weakening the node model."
          :code $ quote $ defn read-expr (raw)
            match (read-node raw)
              (CirruExprShape expr) expr
              _ $ raise "|Expected Cirru expression node"
          :schema $ quote $ Fn Raw (-> CirruExprShape) (:generics Raw)
        'read-file-entry $ %{} 'CodeEntry
          :code $ quote $ defn read-file-entry (raw)
            match (try-decode-map-as raw FileEntry)
              (:ok file) file
              (:err _e)
                let
                    fields $ internal-entry-fields raw :FileEntry
                    definitions $ match (get fields :defs)
                      (:some v)
                        decode-map-as v $ Map String app.schema/WireValue
                      (:none) (raise |Missing-defs-in-FileEntry)
                    ns-entry $ match (get fields :ns)
                      (:some v) (read-code-entry v)
                      (:none) (raise |Missing-ns-in-FileEntry)
                    defs $ filter-map-kv definitions $ fn (name entry)
                      fn-type $ Fn String WireValue $ -> (MapEntryDecision String CodeEntry)
                      MapEntryDecision :keep name $ read-code-entry entry
                    source-view $ match (get fields :source-view)
                      (:some sv) (read-source-option sv)
                      (:none) None
                  FileEntry :ns ns-entry :defs defs :source-view source-view
          :schema $ quote $ Fn Raw (-> FileEntry) (:generics Raw)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-entry-fields-recover-to-local-model)
            :code $ quote $ let
                node $ syntax->node ([] |ns |demo.main) |fixture 12
                entry $ CodeEntry :doc |legacy :code node :examples ([]) :source-entry None
                expected $ FileEntry :ns entry :defs ({}) :source-view None
                legacy $ {}
                  :ns $ dissoc (&struct:to-map entry) :source-entry
                  :defs $ {}
              assert= expected $ read-file-entry $ .unwrap
                try-parse-cirru-edn-as (format-cirru-edn legacy) app.schema/WireValue
            :tags $ #{} :unit
        'read-node $ %{} 'CodeEntry
          :code $ quote $ defn read-node (raw)
            match (try-decode-map-as raw CirruNode)
              (:ok node) node
              (:err _e)
                match (try-struct->map raw)
                  (:some fields)
                    let
                        at $ match (get fields :at)
                          (:some v) (decode-map-as v 'Number)
                          (:none) (raise |Missing-at-in-Cirru-node)
                        by $ match (get fields :by)
                          (:some v) (decode-map-as v 'String)
                          (:none) (raise |Missing-by-in-Cirru-node)
                      match (get fields :text)
                        (:some raw-text)
                          let
                              text $ decode-map-as raw-text 'String
                            assert-type (CirruLeafShape :at at :by by :text text) CirruNode
                        (:none)
                          match (get fields :data)
                            (:some raw-data-val)
                              let
                                  raw-data $ decode-map-as raw-data-val $ Map String Dynamic
                                  data $ filter-map-kv raw-data $ fn (key child)
                                    fn-type $ Fn String Dynamic $ -> (MapEntryDecision String app.schema/CirruNode)
                                    MapEntryDecision :keep key $ read-node child
                                assert-type (CirruExprShape :at at :by by :data data) CirruNode
                            (:none) (raise |Unknown-Cirru-node-kind)
                  (:none) (raise |Expected-Cirru-node-Struct)
          :schema $ quote $ Fn Raw (-> CirruNode) (:generics Raw) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |checked-wire-recovery-keeps-local-identity)
            :code $ quote $ let
                leaf $ CirruLeafShape :at 1 :by "|中文作者" :text "|🐈"
                nested $ CirruExprShape :at 2 :by |other :data $ {}
                root $ CirruExprShape :at 3 :by "|中文作者" :data $ {} (|b nested) (|a leaf)
                restored $ read-node $ .unwrap
                  try-parse-cirru-edn-as (format-cirru-edn root) app.schema/WireValue
              assert= true $ identical? root $ read-node root
              assert=
                [] "|🐈" $ []
                node->syntax restored
              assert= true $ cirru-node-equal? root restored
              assert= true $ identical? root $ .unwrap
                node-at-path root $ []
            :tags $ #{} :unit
        'read-optional-code-entry $ %{} 'CodeEntry
          :code $ quote $ defn read-optional-code-entry (raw)
            match
              try-decode-map-as raw $ Option CodeEntry
              (:ok opt) opt
              (:err _e) None
          :schema $ quote $ Fn Raw
            -> $ Option CodeEntry
            :generics Raw
        'read-optional-file-entry $ %{} 'CodeEntry
          :code $ quote $ defn read-optional-file-entry (raw)
            match
              try-decode-map-as raw $ Option app.schema/FileEntry
              (:ok opt) opt
              (:err _e)
                match
                  decode-map-as raw $ Option app.schema/WireValue
                  (:some file)
                    Some $ read-file-entry file
                  (:none) None
          :schema $ quote $ Fn Raw
            -> $ Option FileEntry
            :generics Raw
          :tests $ [] $ %{} 'TestEntry (:name |optional-file-wire-restores-local-model)
            :code $ quote $ let
                entry $ CodeEntry :doc |fixture :code
                  syntax->node ([] |ns |demo.main) |fixture 12
                  , :examples ([]) :source-entry None
                file $ FileEntry :ns entry :defs ({}) :source-view None
              assert= None $ read-optional-file-entry $ .unwrap
                try-parse-cirru-edn-as (format-cirru-edn None) app.schema/WireValue
              assert= (Some file)
                read-optional-file-entry $ .unwrap $ try-parse-cirru-edn-as
                  format-cirru-edn $ Some file
                  , app.schema/WireValue
            :tags $ #{} :unit
        'read-optional-text $ %{} 'CodeEntry
          :doc "|Decode a legacy text field, treating both missing and explicit nil as absent."
          :code $ quote $ defn read-optional-text (raw)
            match raw
              (:none) None
              (:some value)
                match (try-decode-map-as value String)
                  (:ok s) (Some s)
                  (:err _e)
                    match
                      try-decode-map-as value $ Option String
                      (:ok opt) opt
                      (:err _e2) None
          :schema $ quote $ Fn (Option T)
            -> $ Option String
            :generics T
        'read-source-option $ %{} 'CodeEntry
          :code $ quote $ defn read-source-option (raw)
            decode-map-as raw $ Option String
          :schema $ quote $ Fn Raw
            -> $ Option String
            :generics Raw
        'router $ %{} 'CodeEntry
          :code $ quote $ def router
            let
                none-val $ assert-type None $ Option WireValue
                empty-map $ assert-type ({}) (Map WireValue WireValue)
              ->
                assert-type ({}) (Map Tag WireValue)
                assoc :name none-val
                assoc :title none-val
                assoc :data empty-map
                assoc :router none-val
          :schema $ quote $ Map Tag WireValue
        'session $ %{} 'CodeEntry
          :code $ quote $ def session
            let
                empty-list $ assert-type ([]) (List WireValue)
                none-val $ assert-type None $ Option WireValue
                writer $ ->
                  assert-type ({}) (Map WireValue WireValue)
                  assoc :selected-ns none-val
                  assoc :draft-ns none-val
                  assoc :peek-def none-val
                  assoc :pointer 0
                  assoc :stack empty-list
                  assoc :picker-coord none-val
              ->
                assert-type ({}) (Map Tag WireValue)
                assoc :user-id none-val
                assoc :id none-val
                assoc :router $ RouterView :files
                assoc :notifications empty-list
                assoc :writer writer
                assoc :theme :star-trail
          :schema $ quote $ Map Tag WireValue
        'string-equal-legacy? $ %{} 'CodeEntry
          :code $ quote $ defn string-equal-legacy? (expected raw)
            match (try-decode-map-as raw String)
              (:ok actual) (= expected actual)
              (:err _) false
          :schema $ quote $ Fn String T (-> Bool) (:generics T)
          :tests $ [] $ %{} 'TestEntry (:name |typed-and-legacy-values)
            :code $ quote $ do
              assert= true $ string-equal-legacy? |abc |abc
              assert= false $ string-equal-legacy? |abc |def
              assert= false $ string-equal-legacy? |abc None
              assert= false $ string-equal-legacy? |abc false
        'struct->wire $ %{} 'CodeEntry
          :code $ quote $ defn struct->wire (s)
            match (try-struct->map s)
              (:some fields)
                decode-map-as fields $ Map app.schema/WireValue app.schema/WireValue
              (:none) (decode-map-as s app.schema/WireValue)
          :schema $ quote $ Fn S (-> WireValue) (:generics S) (:open :decode)
        'syntax->node $ %{} 'CodeEntry
          :code $ quote $ defn syntax->node (syntax author timestamp)
            match syntax
              (String text) (CirruLeafShape :by author :at timestamp :text text)
              (List children)
                CirruExprShape :by author :at timestamp :data $ loop
                    result $ {}
                    remaining children
                    next-id bisection-core/mid-id
                  match (first remaining)
                    (:none) result
                    (:some item)
                      recur
                        assoc result next-id $ syntax->node item author timestamp
                        rest remaining
                        bisection-core/bisect next-id bisection-core/max-id
          :schema $ quote $ Fn CirruSyntax String Number (-> CirruNode)
        'update-expr-data $ %{} 'CodeEntry
          :code $ quote $ defn update-expr-data (self f)
            assoc self :data $ f $ :data self
          :schema $ quote $ Fn CirruExprShape
            Fn (Map String CirruNode)
              -> $ Map String CirruNode
            -> CirruExprShape
        'update-expr-data-at $ %{} 'CodeEntry
          :code $ quote $ defn update-expr-data-at (self p f)
            update-expr-data self $ fn (d)
              fn-type $ Fn (Map String app.schema/CirruNode)
                -> $ Map String app.schema/CirruNode
              update d p f
          :schema $ quote $ Fn CirruExprShape String
            Fn CirruNode $ -> CirruNode
            -> CirruExprShape
        'user $ %{} 'CodeEntry
          :code $ quote $ def user
            let
                none-val $ assert-type None $ Option WireValue
              ->
                assert-type ({}) (Map Tag WireValue)
                assoc :name none-val
                assoc :id none-val
                assoc :nickname none-val
                assoc :avatar none-val
                assoc :password none-val
                assoc :theme :star-trail
          :schema $ quote $ Map Tag WireValue
        'wire->str $ %{} 'CodeEntry
          :code $ quote $ defn wire->str (v)
            match v
              (String s) s
              (Number n) (str n)
              (Bool b) (str b)
              (Tag t) (to-string t)
              _ |
          :schema $ quote $ Fn WireValue (-> String)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema $ :require (bisection-key.core :as bisection-core) (bisection-key.util :as bisection) (app.bookmark :as bookmark)
    'app.server $ %{} 'FileEntry
      :defs $ {}
        '*client-caches $ %{} 'CodeEntry
          :code $ quote $ defref *client-caches
            assert-type ({})
              Map String $ Map schema/WireValue schema/WireValue
          :schema $ quote $ Ref
            Map String $ Map schema/WireValue schema/WireValue
        '*reader-db $ %{} 'CodeEntry
          :code $ quote $ defref *reader-db @*writer-db
          :schema $ quote $ Ref (Map schema/WireValue schema/WireValue)
        '*writer-db $ %{} 'CodeEntry
          :code $ quote $ defref *writer-db
            assoc initial-db :sessions $ assert-type ({}) (Map schema/WireValue schema/WireValue)
          :schema $ quote $ Ref (Map schema/WireValue schema/WireValue)
        'ChalkHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ChalkHost
            .gray $ Fn app.server/ChalkHost String $ -> String
            .blue $ Fn app.server/ChalkHost String $ -> String
            .red $ Fn app.server/ChalkHost String $ -> String
            .yellow $ Fn app.server/ChalkHost String $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'GazeWatcherHost $ %{} 'CodeEntry
          :code $ quote $ deftrait GazeWatcherHost
            .on $ Fn app.server/GazeWatcherHost String
              Fn String (-> Unit) (:features :io :js-ffi :state)
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :on |on
          :schema $ quote Trait
        'HttpResponseHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HttpResponseHost
            .set-header $ Fn app.server/HttpResponseHost String String $ -> Unit
            .write-head $ Fn app.server/HttpResponseHost Number $ -> Unit
            .end $ Fn app.server/HttpResponseHost String $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} (:end |end) (:set-header |setHeader) (:write-head |writeHead)
          :schema $ quote Trait
        'HttpServerHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HttpServerHost
            .listen $ Fn app.server/HttpServerHost Number
              Fn (-> Unit) (:features :io :js-ffi)
              -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :listen |listen
          :schema $ quote Trait
        'compile-all-files! $ %{} 'CodeEntry
          :code $ quote $ defn compile-all-files! (_configs) (save-files! None |system)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (-> Unit) (:features :io :js-ffi :state)
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op sid)
            when config/dev? $ js/console.log |Action op sid
            match op
              (:effect/save-files) (save-files! None sid)
              (:effect/save-ns namespace)
                save-files!
                  Some $ decode-map-as namespace 'String
                  , sid
              (:ping) &unit
              _ $ reset! *writer-db $ decode-map-as
                updater
                  decode-map-as @*writer-db $ Map app.schema/WireValue app.schema/WireValue
                  , op sid (new-op-id) (shared/now-ms)
                Map app.schema/WireValue app.schema/WireValue
            , &unit
          :schema $ quote $ Fn schema/DispatchOp String (-> Unit) (:features :io :js-ffi :state)
        'expose-files! $ %{} 'CodeEntry
          :code $ quote $ defn expose-files! (port)
            let
                create-server! $ js-cast createServer $ Fn
                  Fn JsObject JsObject (-> Unit) (:features :io :js-ffi)
                  -> app.server/HttpServerHost
                read-file! $ js-cast readFile $ Fn String String
                  Fn (JsNullish JsObject) String (-> Unit) (:features :js-ffi)
                  -> Unit
                server $ create-server! $ fn (req raw-res)
                  fn-type $ Fn JsObject JsObject (-> Unit) (:features :io :js-ffi)
                  let
                      res $ js-cast raw-res 'app.server/HttpResponseHost
                    .set-header res |Access-Control-Allow-Origin |*
                    .set-header res |Access-Control-Allow-Headers |*
                    if
                      = |OPTIONS $ match
                        try-decode-map-as (js-ffi.contract/object-field |IncomingMessage req |method) String
                        (:ok value) value
                        (:err _message) |
                      do (.write-head res 200) (.end res |OK)
                      match
                        match
                          try-decode-map-as (js-ffi.contract/object-field |IncomingMessage req |url) String
                          (:ok value) value
                          (:err _message) |
                        |/ $ .end res "|echo from Calcit Editor"
                        |/favicon.ico $ do (.write-head res 404) (.end res |)
                        |/load-error $ read-file! |./.calcit-error.cirru |utf8 $ make-file-response res
                        |/load-calcit $ read-file! |./calcit.cirru |utf8 $ make-file-response res
                        |/calcit-data $ read-file! |./calcit.cirru |utf8 $ make-file-response res
                        _ $ do (.write-head res 404) (.end res "|not found. check url")
                    , &unit
              .listen server port $ fn ()
                fn-type $ Fn (-> Unit) (:features :io :js-ffi)
                let
                    link $ .blue (js-cast chalk 'app.server/ChalkHost) (str |http://localhost: port)
                  println $ str "|port " port "| ok, local configs exposed on " link
                , &unit
              , &unit
          :schema $ quote $ Fn Number (-> Unit) (:features :io :js-ffi)
        'initial-db $ %{} 'CodeEntry
          :code $ quote $ def initial-db (load-initial-db!)
          :schema $ quote $ Map schema/WireValue schema/WireValue
        'load-initial-db! $ %{} 'CodeEntry
          :code $ quote $ defn load-initial-db! ()
            decode-map-as (storage/load-project-state! storage-file) (Map app.schema/WireValue app.schema/WireValue)
          :schema $ quote $ Fn
            -> $ Map schema/WireValue schema/WireValue
            :features :io :js-ffi
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            if config/dev? $ calcit.js/load-console-formatter!
            let
                configs $ decode-map-as
                  .unwrap-or (get initial-db :configs) (app.util/empty-wire-map)
                  Map app.schema/WireValue app.schema/WireValue
                cli-configs $ get-cli-configs!
              if
                = (get cli-configs :op) (Some |compile)
                compile-all-files! configs
                do (start-server! configs) (check-version!)
                  dispatch! (schema/DispatchOp :analyze/refresh-usages-dict) |system
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state) (:open :decode)
        'make-file-response $ %{} 'CodeEntry
          :code $ quote $ defn make-file-response (res)
            fn (err content)
              fn-type $ Fn (JsNullish JsObject) String (-> Unit) (:features :js-ffi)
              match (js-nullish->option err)
                (:some e)
                  do (.write-head res 400)
                    .end res $ format-cirru-edn-as
                      {} $ :message $ str e
                      Map Tag String
                (:none)
                  do (.set-header res |Content-Type |text/plain) (.write-head res 200) (.end res content)
          :schema $ quote $ Fn HttpResponseHost
            -> $ Fn (JsNullish JsObject) String (-> Unit) (:features :js-ffi)
            :features :js-ffi
        'new-op-id $ %{} 'CodeEntry
          :code $ quote $ defn new-op-id ()
            let
                gen-id! $ js-cast nanoid $ Fn (-> String)
              gen-id!
          :schema $ quote $ Fn (-> String) (:features :js-ffi)
        'on-file-change! $ %{} 'CodeEntry
          :code $ quote $ defn on-file-change! ()
            match
              try-js $ do $ let
                  project $ storage/read-source-project! storage-file
                  db $ decode-map-as @*writer-db $ Map app.schema/WireValue app.schema/WireValue
                  same-source? $ = (get db :source-revision)
                    Some $ :source-revision project
                  same-manifest? $ = (get db :source-manifest-revision)
                    Some $ :source-manifest-revision project
                when
                  not $ and same-source? same-manifest?
                  let
                      next $ watcher/file-change db project |watcher (new-op-id) (shared/now-ms)
                    reset! *writer-db $ decode-map-as next $ Map app.schema/WireValue app.schema/WireValue
                    storage/save-editor-state! storage-file next
                    dispatch! (schema/DispatchOp :analyze/refresh-usages-dict) |watcher
                , &unit
              (:ok _) &unit
              (:err error-msg)
                do (eprintln error-msg)
                  dispatch!
                    schema/DispatchOp :notify/push-message $ [] (assert-type :error schema/WireValue) (assert-type error-msg schema/WireValue)
                    , |watcher
                  , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state) (:open :decode)
        'read-config-port $ %{} 'CodeEntry
          :code $ quote $ defn read-config-port (configured key)
            let
                fallback $ fn ()
                  fn-type $ Fn $ -> Number
                  match (get schema/configs key)
                    (:some v) (decode-map-as v Number)
                    (:none)
                      raise $ str "|Missing default config port for key: " key
              match configured
                (:none) (fallback)
                (:some value)
                  match
                    try-decode-map-as value $ Option Number
                    (:ok opt) (.unwrap-or-else opt fallback)
                    (:err _e) (decode-map-as value Number)
          :schema $ quote $ Fn (Option T) Tag (-> Number) (:generics T)
          :tests $ [] $ %{} 'TestEntry (:name |fallback-and-explicit-port)
            :code $ quote $ do
              assert= 6001 $ read-config-port None :port
              assert= 6001 $ read-config-port (Some None) :port
              assert= 7001 $ read-config-port (Some 7001) :port
            :tags $ #{} :unit
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            println $ .gray (js-cast chalk 'app.server/ChalkHost) "|code updated."
            sync-clients! @*reader-db
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-loop! $ %{} 'CodeEntry
          :code $ quote $ defn render-loop! ()
            if (not= @*reader-db @*writer-db)
              do (reset! *reader-db @*writer-db) (; println "|render loop") (sync-clients! @*reader-db)
            node/set-timeout!
              fn ()
                fn-type $ Fn (-> Unit) (:features :io :js-ffi :state)
                render-loop!
                , &unit
              , 20
          :schema $ quote $ Fn (-> node/NodeTimerHost) (:features :io :js-ffi :state)
        'run-server! $ %{} 'CodeEntry
          :code $ quote $ defn run-server! (dispatch! port)
            wss-serve! port $ {}
              :on-open $ fn (sid _socket)
                fn-type $ Fn String ws-edn.server/NodeWebSocketHost $ -> Unit
                dispatch! (schema/DispatchOp :session/connect) sid
                println $ str |client-connected: sid
                , &unit
              :on-data $ fn (sid action)
                fn-type $ Fn String schema/WireValue $ -> Unit
                dispatch! (decode-map-as action app.schema/DispatchOp) sid
              :on-close $ fn (sid _code)
                fn-type $ Fn String Number $ -> Unit
                println $ str |client-disconnected: sid
                dispatch! (schema/DispatchOp :session/disconnect) sid
              :on-error $ fn (error)
                fn-type $ Fn JsObject $ -> Unit
                eprintln error
                , &unit
              :class-mapper $ {} (:Expr schema/CirruExpr) (:Leaf schema/CirruLeaf)
          :schema $ quote $ Fn
            Fn schema/DispatchOp String (-> Unit) (:features :io :js-ffi :state)
            , Number (-> ws-edn.server/NodeWebSocketServerHost) (:features :io :js-ffi :state)
        'save-files! $ %{} 'CodeEntry
          :code $ quote $ defn save-files! (selected sid)
            match
              try-js $ do $ let
                  db $ decode-map-as @*writer-db $ Map app.schema/WireValue app.schema/WireValue
                  receipt $ storage/save-project! storage-file db selected
                  next $ writer/accept-project-save db receipt selected sid (new-op-id) (shared/now-ms)
                reset! *writer-db $ decode-map-as next $ Map app.schema/WireValue app.schema/WireValue
                storage/save-editor-state! storage-file next
                , &unit
              (:ok _) &unit
              (:err error-msg)
                do (eprintln error-msg)
                  reset! *writer-db $ decode-map-as
                    updater
                      decode-map-as @*writer-db $ Map app.schema/WireValue app.schema/WireValue
                      schema/DispatchOp :notify/push-message $ [] (assert-type :error schema/WireValue) (assert-type error-msg schema/WireValue)
                      , sid (new-op-id) (shared/now-ms)
                    Map app.schema/WireValue app.schema/WireValue
                  , &unit
          :schema $ quote $ Fn (Option String) String (-> Unit) (:features :io :js-ffi :state) (:open :decode)
        'start-server! $ %{} 'CodeEntry
          :code $ quote $ defn start-server! (configs)
            pick-port!
              read-config-port (get configs :port) :port
              fn (unoccupied-port) (run-server! dispatch! unoccupied-port) &unit
            pick-http-port!
              read-config-port (get configs :expose-port) :expose-port
              fn (unoccupied-port) (expose-files! unoccupied-port) &unit
            render-loop!
            watch-file!
            js/process.on |SIGINT $ fn (_code)
              match
                try-js $ do $ let
                    db $ decode-map-as @*writer-db $ Map app.schema/WireValue app.schema/WireValue
                  storage/save-editor-state! storage-file db
                  if
                    = (get db :recovery-mode) (Some true)
                    println "|Recovery view closed; original editor archive was preserved."
                    println "|Saved editor state in .calcit/editor-state.cirru"
                  js/process.exit
                  , &unit
                (:ok _) &unit
                (:err error-msg)
                  do (eprintln error-msg) &unit
            , &unit
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (-> Unit) (:features :io :js-ffi :state)
        'storage-file $ %{} 'CodeEntry
          :code $ quote $ def storage-file
            node/path-join (node/cwd) (:storage-file config/site)
          :schema $ quote String
        'sync-clients! $ %{} 'CodeEntry
          :code $ quote $ defn sync-clients! (db)
            let
                open-db $ decode-map-as db $ Map app.schema/WireValue app.schema/WireValue
              wss-each! $ fn (sid _socket)
                fn-type $ Fn String ws-edn.server/NodeWebSocketHost $ -> Unit
                let
                    session $ match (app.util/path-get-2 open-db :sessions sid)
                      (:ok value)
                        decode-map-as value $ Map app.schema/WireValue app.schema/WireValue
                      (:err _err)
                        decode-map-as ({}) (Map app.schema/WireValue app.schema/WireValue)
                    new-store $ decode-map-as (twig-container open-db session) (Map app.schema/WireValue app.schema/WireValue)
                    changed? $ match (get @*client-caches sid)
                      (:some old-store) (not= old-store new-store)
                      (:none) true
                  when changed?
                    wss-send! sid $ [] (assert-type :snapshot schema/WireValue)
                      assert-type (format-cirru-edn new-store) schema/WireValue
                    swap! *client-caches assoc sid new-store
                , &unit
            , &unit
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (-> Unit) (:features :io :js-ffi :state)
        'watch-file! $ %{} 'CodeEntry
          :code $ quote $ defn watch-file! ()
            let
                gaze-fn $ js-cast gaze $ Fn JsObject
                  Fn (JsNullish JsObject) JsObject (-> Unit) (:features :io :js-ffi :state)
                  -> Unit
              gaze-fn
                calcit.js/js-array storage-file $ node/path-join (node/cwd) |deps.cirru
                fn (error raw-watcher)
                  fn-type $ Fn (JsNullish JsObject) JsObject (-> Unit) (:features :io :js-ffi :state)
                  match (js-nullish->option error)
                    (:some e) (js/console.error e)
                    (:none)
                      let
                          watcher $ js-cast raw-watcher 'app.server/GazeWatcherHost
                        .on watcher |changed $ fn (_filepath)
                          fn-type $ Fn String (-> Unit) (:features :io :js-ffi :state)
                          js/setTimeout on-file-change! 20
                          , &unit
                  , &unit
              , &unit
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.server $ :require (app.schema :as schema)
          app.updater :refer $ updater
          app.util.env :refer $ pick-port! pick-http-port!
          |chalk :default chalk
          |path :as path
          |fs :as fs
          |gaze :default gaze
          |node:http :refer $ createServer
          |node:fs :refer $ readFile
          ws-edn.server :refer $ wss-serve! wss-send! wss-each!
          app.twig.container :refer $ twig-container
          app.util.env :refer $ check-version!
          app.config :as config
          cumulo-util.file :refer $ write-mildly!
          app.util.env :refer $ get-cli-configs!
          |nanoid :refer $ nanoid
          app.updater.analyze :refer $ parse-all-deps
          js-ffi.node :as node
          js-ffi.shared :as shared
          app.storage :as storage
          app.updater.watcher :as watcher
          app.updater.writer :as writer
    'app.source $ %{} 'FileEntry
      :defs $ {}
        'CliProjectWire $ %{} 'CodeEntry
          :code $ quote $ defstruct CliProjectWire (:package String)
            :namespace-views $ Map String String
            :configs $ Map app.schema/WireValue app.schema/WireValue
            :entries $ Map String $ Map app.schema/WireValue app.schema/WireValue
            :source-config String
            :source-revision String
            :source-templates $ Map Tag String
            :source-manifest-revision String
          :schema $ quote StructDef
        'ImportedFile $ %{} 'CodeEntry
          :code $ quote $ def ImportedFile
            defstruct :ImportedFile (:file app.schema/FileEntry) (:source-view String)
          :schema $ quote StructDef
        'SourceProject $ %{} 'CodeEntry
          :code $ quote $ defstruct SourceProject (:package String)
            :files $ Map String app.schema/FileEntry
            :configs $ Map app.schema/WireValue app.schema/WireValue
            :entries $ Map String $ Map app.schema/WireValue app.schema/WireValue
            :source-config String
            :source-revision String
            :source-templates $ Map Tag String
            :source-manifest-revision String
          :schema $ quote StructDef
        'SourceSave $ %{} 'CodeEntry
          :code $ quote $ defenum SourceSave (:saved String) (:unchanged String)
          :schema $ quote EnumDef
        'SourceSaveWire $ %{} 'CodeEntry
          :code $ quote $ defstruct SourceSaveWire (:changed Bool) (:source-revision String)
          :schema $ quote StructDef
        'cirru-leaf=? $ %{} 'CodeEntry
          :code $ quote $ defn cirru-leaf=? (node expected)
            match node
              (String s) (= s expected)
              _ false
          :schema $ quote $ Fn CirruNode String (-> Bool)
        'cirru-struct-fields $ %{} 'CodeEntry
          :code $ quote $ defn cirru-struct-fields (expr expected-tag)
            let
                head $ .unwrap-or (get expr 0) (assert-type | CirruNode)
                tag-leaf $ .unwrap-or (get expr 1) (assert-type | CirruNode)
              when
                or
                  not $ cirru-leaf=? head |%{}
                  not $ cirru-leaf=? tag-leaf $ str |' expected-tag
                raise $ str "|Expected CLI struct %" expected-tag
              foldl (drop expr 2)
                assert-type ({}) (Map String CirruNode)
                fn (acc item)
                  fn-type $ Fn (Map String CirruNode) CirruNode $ -> (Map String CirruNode)
                  match item
                    (List pair)
                      match (get pair 0)
                        (:some k-node)
                          match k-node
                            (String k)
                              match (get pair 1)
                                (:some v) (assoc acc k v)
                                (:none) acc
                            _ acc
                        (:none) acc
                    _ acc
          :schema $ quote $ Fn (List CirruNode) String
            -> $ Map String CirruNode
        'cirru-struct-set-field $ %{} 'CodeEntry
          :code $ quote $ defn cirru-struct-set-field (expr field-key new-val)
            let
                head $ take expr 2
                rest-items $ drop expr 2
                found $ any? rest-items $ fn (item)
                  fn-type $ Fn CirruNode $ -> Bool
                  match item
                    (List pair)
                      match (get pair 0)
                        (:some k)
                          and
                            &>= (count pair) 2
                            cirru-leaf=? k field-key
                        (:none) false
                    _ false
                updated $ map rest-items $ fn (item)
                  fn-type $ Fn CirruNode $ -> CirruNode
                  match item
                    (List pair)
                      match (get pair 0)
                        (:some k)
                          if
                            and
                              &>= (count pair) 2
                              cirru-leaf=? k field-key
                            assert-type
                              [] (assert-type field-key CirruNode) new-val
                              , CirruNode
                            , item
                        (:none) item
                    _ item
              concat head $ if found updated $ conj updated
                assert-type
                  [] (assert-type field-key CirruNode) new-val
                  , CirruNode
          :schema $ quote $ Fn (List CirruNode) String CirruNode
            -> $ List CirruNode
        'cirru-unquote-code $ %{} 'CodeEntry
          :code $ quote $ defn cirru-unquote-code (node)
            match node
              (List xs)
                match (get xs 0)
                  (:some head)
                    if (cirru-leaf=? head |quote)
                      match (get xs 1)
                        (:some val) val
                        (:none) (raise |Expected-quote-expression)
                      raise |Expected-quote-expression
                  (:none) (raise |Expected-quote-expression)
              _ $ raise |Expected-quote-expression
          :schema $ quote $ Fn CirruNode (-> schema/CirruSyntax)
        'cirru-unquote-string $ %{} 'CodeEntry
          :code $ quote $ defn cirru-unquote-string (node)
            match node
              (String s)
                if (.starts-with? s ||) (.slice s 1) s
              _ $ raise |Expected-Cirru-string-leaf
          :schema $ quote $ Fn CirruNode (-> String)
        'editor-archive-state $ %{} 'CodeEntry
          :code $ quote $ defn editor-archive-state (db)
            select-keys db $ [] :package :files :saved-files :configs :saved-configs :entries :saved-entries :users :source-revision :source-manifest-revision
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |retain-baselines-without-runtime-state)
            :code $ quote $ let
                archive $ editor-archive-state $ {}
                  :files $ {}
                  :saved-files $ {} $ |pending |original
                  :saved-configs $ {} $ :version |1.0.0
                  :saved-entries $ {}
                  :source-revision |source
                  :source-manifest-revision |manifest
                  :sessions $ {} $ |secret |runtime
                  :usages-dict $ {}
              assert=
                Some $ {} $ |pending |original
                get archive :saved-files
              assert= (Some |manifest) (get archive :source-manifest-revision)
              assert= false $ contains? archive :sessions
              assert= false $ contains? archive :usages-dict
            :tags $ #{} :unit
        'edn-value->tagged-json $ %{} 'CodeEntry
          :code $ quote $ defn edn-value->tagged-json (v)
            match v
              (:nil)
                JsonValue :object $ {} $ |kind (JsonValue :string |null)
              (:bool b)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |bool
                  |value $ JsonValue :bool b
              (:number n)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |number
                  |value $ JsonValue :number n
              (:string s)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |string
                  |value $ JsonValue :string s
              (:tag t)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |tag
                  |value $ JsonValue :string t
              (:symbol s)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |symbol
                  |value $ JsonValue :string s
              (:list xs)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |list
                  |items $ JsonValue :array $ map xs edn-value->tagged-json
              (:set xs)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |set
                  |items $ JsonValue :array $ map (.to-list xs) edn-value->tagged-json
              (:map m)
                JsonValue :object $ {}
                  |kind $ JsonValue :string |map
                  |pairs $ JsonValue :array $ map-list-kv m
                    fn (k item)
                      fn-type $ Fn EdnValue EdnValue $ -> JsonValue
                      JsonValue :array $ [] (edn-value->tagged-json k) (edn-value->tagged-json item)
          :schema $ quote $ Fn EdnValue (-> JsonValue)
        'encode-save-receipt-edn $ %{} 'CodeEntry
          :code $ quote $ defn encode-save-receipt-edn (changed revision)
            format-cirru-edn-as (SourceSaveWire :changed changed :source-revision revision) SourceSaveWire
          :schema $ quote $ Fn Bool String (-> String)
        'encode-snapshot-frame-edn $ %{} 'CodeEntry
          :code $ quote $ defn encode-snapshot-frame-edn (frame-json)
            match (json:parse frame-json)
              (:err err)
                raise $ str "|Invalid snapshot frame JSON: " err
              (:ok root-val)
                let
                    obj $ json-expect-object root-val
                    revision $ json-expect-string $ match (get obj |revision)
                      (:some v) v
                      (:none) (raise "|Missing revision in snapshot frame")
                    manifest-rev $ json-expect-string $ match (get obj |manifestRevision)
                      (:some v) v
                      (:none) (raise "|Missing manifestRevision in snapshot frame")
                    source-config $ json-expect-string $ match (get obj |sourceConfig)
                      (:some v) v
                      (:none) (raise "|Missing sourceConfig in snapshot frame")
                    pkg $ json-expect-string $ match (get obj |package)
                      (:some v) v
                      (:none) (raise "|Missing package in snapshot frame")
                    ver $ json-expect-string $ match (get obj |version)
                      (:some v) v
                      (:none) (raise "|Missing version in snapshot frame")
                    primary-map $ assoc
                      json-entry->wire-map $ match (get obj |primary)
                        (:some v) v
                        (:none) (raise "|Missing primary in snapshot frame")
                      assert-type :version schema/WireValue
                      assert-type ver schema/WireValue
                    entries-arr $ json-expect-array $ match (get obj |entries)
                      (:some v) v
                      (:none) (raise "|Missing entries in snapshot frame")
                    init-entries $ assert-type ({})
                      Map String $ Map schema/WireValue schema/WireValue
                    entries-map $ foldl entries-arr init-entries $ fn (acc item)
                      fn-type $ Fn
                        Map String $ Map schema/WireValue schema/WireValue
                        , JsonValue $ ->
                          Map String $ Map schema/WireValue schema/WireValue
                      let
                          pair $ json-expect-array item
                          name $ json-expect-string $ match (get pair 0)
                            (:some v) v
                            (:none) (raise "|Missing entry name in snapshot frame")
                          entry-val $ match (get pair 1)
                            (:some v) v
                            (:none) (raise "|Missing entry value in snapshot frame")
                        assoc acc name $ json-entry->wire-map entry-val
                    views-arr $ json-expect-array $ match (get obj |namespaceViews)
                      (:some v) v
                      (:none) (raise "|Missing namespaceViews in snapshot frame")
                    init-views $ assert-type ({}) (Map String String)
                    views-map $ foldl views-arr init-views $ fn (acc item)
                      fn-type $ Fn (Map String String) JsonValue $ -> (Map String String)
                      let
                          pair $ json-expect-array item
                          name $ json-expect-string $ match (get pair 0)
                            (:some v) v
                            (:none) (raise "|Missing namespace name in snapshot frame")
                          view $ json-expect-string $ match (get pair 1)
                            (:some v) v
                            (:none) (raise "|Missing namespace view in snapshot frame")
                        assoc acc name view
                    tmpl-obj $ json-expect-object $ match (get obj |entryTemplates)
                      (:some v) v
                      (:none) (raise "|Missing entryTemplates in snapshot frame")
                    templates-map $ {}
                      :file $ json-expect-string $ match (get tmpl-obj |file)
                        (:some v) v
                        (:none) (raise "|Missing file template in snapshot frame")
                      :ns $ json-expect-string $ match (get tmpl-obj |ns)
                        (:some v) v
                        (:none) (raise "|Missing ns template in snapshot frame")
                      :def $ json-expect-string $ match (get tmpl-obj |def)
                        (:some v) v
                        (:none) (raise "|Missing def template in snapshot frame")
                    wire $ CliProjectWire :package pkg :namespace-views views-map :configs primary-map :entries entries-map :source-config source-config :source-revision revision :source-templates templates-map :source-manifest-revision manifest-rev
                  format-cirru-edn wire
          :schema $ quote $ Fn String (-> String)
        'entry-fields $ %{} 'CodeEntry
          :code $ quote $ defn entry-fields (raw expected-name)
            match (try-struct->map raw)
              (:some fields)
                decode-map-as fields $ Map app.schema/WireValue app.schema/WireValue
              (:none) (raise |Expected-CLI-entry-struct)
          :schema $ quote $ Fn Input Tag
            -> $ Map schema/WireValue schema/WireValue
            :generics Input
        'export-cli-file $ %{} 'CodeEntry
          :code $ quote $ defn export-cli-file (file templates)
            let
                view $ match (:source-view file)
                  (:some v) v
                  (:none)
                    match (get templates :file)
                      (:some t) t
                      (:none) (raise "|Missing :file template")
                parsed $ parse-cirru-list view
                root-node $ match (first parsed)
                  (:some n) n
                  (:none) (raise |Expected-official-namespace-view)
                ns-node $ export-entry-cirru (:ns file)
                  match (get templates :ns)
                    (:some t) t
                    (:none) (raise "|Missing :ns template")
                  , |NsEntry
                def-template $ match (get templates :def)
                  (:some t) t
                  (:none) (raise "|Missing :def template")
                def-entries $ sort
                  &map:to-list $ :defs file
                  fn (a b)
                    fn-type $ Fn (Tuple String schema/CodeEntry) (Tuple String schema/CodeEntry) (-> Number)
                    &compare (nth a 0) (nth b 0)
                def-pairs $ map def-entries $ fn (pair)
                  fn-type $ Fn (Tuple String schema/CodeEntry) (-> CirruNode)
                  let
                      name $ nth pair 0
                      entry $ nth pair 1
                      entry-node $ export-entry-cirru entry def-template |CodeEntry
                    assert-type
                      []
                        assert-type (str |' name) CirruNode
                        , entry-node
                      , CirruNode
                defs-node $ assert-type
                  prepend def-pairs $ assert-type |{} CirruNode
                  , CirruNode
              match root-node
                (List expr)
                  let
                      _ $ cirru-struct-fields expr |FileEntry
                      with-ns $ cirru-struct-set-field expr |:ns ns-node
                      with-defs $ cirru-struct-set-field with-ns |:defs defs-node
                    format-cirru $ [] $ assert-type with-defs CirruNode
                _ $ raise |Expected-official-namespace-view
          :schema $ quote $ Fn schema/FileEntry (Map Tag String) (-> String)
        'export-entry $ %{} 'CodeEntry
          :code $ quote $ defn export-entry (entry template-view expected-name)
            format-cirru $ [] $ export-entry-cirru entry template-view (to-string expected-name)
          :schema $ quote $ Fn schema/CodeEntry String Tag (-> String)
        'export-entry-cirru $ %{} 'CodeEntry
          :code $ quote $ defn export-entry-cirru (entry template-view expected-name)
            let
                view $ .unwrap-or (:source-entry entry) template-view
                parsed $ parse-cirru-list view
                root-node $ match (first parsed)
                  (:some n) n
                  (:none) (raise |Expected-official-entry-view)
                syntax $ schema/node->syntax $ :code entry
                code-node $ assert-type
                  [] |quote $ assert-type syntax CirruNode
                  , CirruNode
                doc-node $ assert-type
                  str || $ :doc entry
                  , CirruNode
              match root-node
                (List expr)
                  let
                      _ $ cirru-struct-fields expr expected-name
                      with-code $ cirru-struct-set-field expr |:code code-node
                      with-doc $ cirru-struct-set-field with-code |:doc doc-node
                    assert-type with-doc CirruNode
                _ $ raise |Expected-official-entry-view
          :schema $ quote $ Fn schema/CodeEntry String String (-> CirruNode)
        'extract-entry-templates-json $ %{} 'CodeEntry
          :code $ quote $ defn extract-entry-templates-json (template-view)
            let
                parsed $ parse-cirru-list template-view
                root-node $ match (first parsed)
                  (:some n) n
                  (:none) (raise "|Expected FileEntry expression in template view")
              match root-node
                (List expr)
                  let
                      fields $ cirru-struct-fields expr |FileEntry
                      ns-node $ match (get fields |:ns)
                        (:some n) n
                        (:none) (raise "|Missing :ns in FileEntry template")
                      defs-node $ match (get fields |:defs)
                        (:some n) n
                        (:none) (raise "|Missing :defs in FileEntry template")
                      init-opt $ assert-type None $ Option CirruNode
                      def-opt $ match defs-node
                        (List def-items)
                          foldl (drop def-items 1) init-opt $ fn (acc item)
                            fn-type $ Fn (Option CirruNode) CirruNode $ -> (Option CirruNode)
                            match acc
                              (:some _) acc
                              (:none)
                                match item
                                  (List pair)
                                    match (get pair 0)
                                      (:some k)
                                        if
                                          or (cirru-leaf=? k |'entry-template) (cirru-leaf=? k |entry-template)
                                          get pair 1
                                          , None
                                      (:none) None
                                  _ None
                        _ $ raise "|Expected :defs map in FileEntry template"
                      def-node $ match def-opt
                        (:some found) found
                        (:none) (raise "|Missing entry-template in FileEntry template")
                    json:stringify $ JsonValue :object $ {}
                      |file $ JsonValue :string template-view
                      |ns $ JsonValue :string $ format-cirru ([] ns-node)
                      |def $ JsonValue :string $ format-cirru ([] def-node)
                _ $ raise "|Expected FileEntry expression in template view"
          :schema $ quote $ Fn String (-> String)
        'import-cli-file $ %{} 'CodeEntry
          :doc "|Read an official CLI namespace view into editor nodes while retaining its complete opaque source view. Only the syntax tree is projected; source metadata remains owned by the CLI."
          :code $ quote $ defn import-cli-file (view author timestamp)
            let
                parsed $ parse-cirru-list view
                root-node $ match (first parsed)
                  (:some n) n
                  (:none) (raise |Expected-FileEntry-expression)
              match root-node
                (List expr)
                  let
                      fields $ cirru-struct-fields expr |FileEntry
                      ns-node $ match (get fields |:ns)
                        (:some n) n
                        (:none) (raise |Missing-ns-in-FileEntry)
                      ns-entry $ import-entry-cirru ns-node |NsEntry author timestamp
                      defs-node $ match (get fields |:defs)
                        (:some n) n
                        (:none) (raise |Missing-defs-in-FileEntry)
                      defs $ match defs-node
                        (List def-items)
                          foldl (drop def-items 1)
                            assert-type ({}) (Map String schema/CodeEntry)
                            fn (acc item)
                              fn-type $ Fn (Map String schema/CodeEntry) CirruNode $ -> (Map String schema/CodeEntry)
                              match item
                                (List pair)
                                  match (get pair 0)
                                    (:some k-node)
                                      match k-node
                                        (String sym-leaf)
                                          match (get pair 1)
                                            (:some v-node)
                                              let
                                                  name $ if (.starts-with? sym-leaf |') (.slice sym-leaf 1) sym-leaf
                                                assoc acc name $ import-entry-cirru v-node |CodeEntry author timestamp
                                            (:none) acc
                                        _ acc
                                    (:none) acc
                                _ acc
                        _ $ raise |Expected-defs-map-in-FileEntry
                      file $ schema/FileEntry :ns ns-entry :defs defs :source-view $ Some view
                    ImportedFile :file file :source-view view
                _ $ raise |Expected-FileEntry-expression
          :schema $ quote $ Fn String String Number (-> ImportedFile)
          :tests $ [] $ %{} 'TestEntry (:name |official-view-to-editor-nodes)
            :code $ quote $ let
                view "|%{} 'FileEntry\n  :ns $ %{} 'NsEntry (:doc |namespace-doc)\n    :code $ quote $ ns demo.main\n  :defs $ {}\n    'keep $ %{} 'CodeEntry (:doc |definition-doc)\n      :code $ quote $ defn keep (value) $ [] value |中文 |🐈\n      :examples $ [] $ quote $ keep 1\n      :schema $ quote $ Fn Number $ -> $ List Dynamic\n      :tags $ #{} :fixture\n      :tests $ [] $ %{} 'TestEntry (:name |retained)\n        :code $ quote $ assert= 1 1\n        :tags $ #{} :unit\n"
                imported $ import-cli-file view |fixture 12
                file $ :file imported
                entry $ .unwrap $ get (:defs file) |keep
              assert= view $ :source-view imported
              assert= |namespace-doc $ :doc $ :ns file
              assert= |definition-doc $ :doc entry
              assert= ([] |ns |demo.main)
                schema/node->syntax $ schema/read-node $ :code (:ns file)
              assert=
                [] |defn |keep ([] |value) ([] |[] |value "||中文" "||🐈")
                schema/node->syntax $ schema/read-node $ :code entry
              assert= 1 $ .len $ :examples entry
              assert= (:source-entry entry)
                :source-entry $ assoc entry :doc |edited-doc
              let
                  templates $ {} (:file view)
                    :ns $ .unwrap $ :source-entry (:ns file)
                    :def $ .unwrap $ :source-entry entry
                  exported $ export-cli-file file templates
                  reimported $ import-cli-file exported |fixture 12
                  restored $ schema/read-file-entry $ .unwrap
                    try-parse-cirru-edn-as (format-cirru-edn file) app.schema/WireValue
                assert= file restored
                assert= (Some view) (:source-view restored)
                assert= |definition-doc $ :doc $ .unwrap
                  get
                    :defs $ :file reimported
                    , |keep
            :tags $ #{} :unit
        'import-cli-project $ %{} 'CodeEntry
          :doc "|Import only official CLI namespace views. Keep the full CLI config opaque and retain source templates/revision; do not parse or reconstruct the Snapshot root."
          :code $ quote $ defn import-cli-project (view author timestamp)
            match (try-parse-cirru-edn-as view CliProjectWire)
              (:err err)
                raise $ str "|Failed to parse CLI project view: " err
              (:ok wire)
                let
                    files $ filter-map-kv (:namespace-views wire)
                      fn (name entry)
                        fn-type $ Fn String String $ -> (MapEntryDecision String schema/FileEntry)
                        MapEntryDecision :keep name $ :file $ import-cli-file entry author timestamp
                  SourceProject :package (:package wire) :files files :configs (:configs wire) :entries (:entries wire) :source-config (:source-config wire) :source-revision (:source-revision wire) :source-templates (:source-templates wire) :source-manifest-revision $ :source-manifest-revision wire
          :schema $ quote $ Fn String String Number (-> SourceProject)
        'import-entry $ %{} 'CodeEntry
          :code $ quote $ defn import-entry (raw expected-name author timestamp)
            let
                fields $ entry-fields raw expected-name
                syntax $ match (get fields :code)
                  (:some v) v
                  (:none) (raise |Missing-code-in-entry)
                doc $ match (get fields :doc)
                  (:some v) (decode-map-as v 'String)
                  (:none) (raise |Missing-doc-in-entry)
                examples $ decode-map-as
                  .unwrap-or (get fields :examples) ([])
                  List app.schema/WireValue
                code $ cirru->tree syntax author timestamp
                source-entry $ Some $ format-cirru-edn raw
              schema/CodeEntry :doc doc :code code :examples examples :source-entry source-entry
          :schema $ quote $ Fn Input Tag String Number (-> schema/CodeEntry) (:generics Input) (:features :io) (:open :decode)
        'import-entry-cirru $ %{} 'CodeEntry
          :code $ quote $ defn import-entry-cirru (node expected-name author timestamp)
            match node
              (List expr)
                let
                    fields $ cirru-struct-fields expr expected-name
                    doc $ match (get fields |:doc)
                      (:some doc-node) (cirru-unquote-string doc-node)
                      (:none) |
                    syntax $ cirru-unquote-code $ match (get fields |:code)
                      (:some v) v
                      (:none) (raise |Missing-code-in-entry)
                    examples $ match (get fields |:examples)
                      (:some ex-node)
                        match ex-node
                          (List ex-list)
                            map (drop ex-list 1)
                              fn (item)
                                fn-type $ Fn CirruNode $ -> schema/WireValue
                                assert-type
                                  format-cirru $ [] item
                                  , schema/WireValue
                          _ $ assert-type ([]) (List schema/WireValue)
                      (:none)
                        assert-type ([]) (List schema/WireValue)
                    code $ schema/syntax->node syntax author timestamp
                    source-entry $ Some $ format-cirru ([] node)
                  schema/CodeEntry :doc doc :code code :examples examples :source-entry source-entry
              _ $ raise |Expected-CLI-entry-list
          :schema $ quote $ Fn CirruNode String String Number (-> schema/CodeEntry)
          :tests $ [] $ %{} 'TestEntry (:name |compact-entry-without-doc-defaults-empty)
            :code $ quote $ let
                parsed $ parse-cirru-list "|%{} 'CodeEntry\n  :code $ quote $ def demo 1"
                entry $ import-entry-cirru
                  .unwrap $ first parsed
                  , |CodeEntry |source 0
              assert= | $ :doc entry
            :tags $ #{} :unit
        'json->cirru-syntax $ %{} 'CodeEntry
          :code $ quote $ defn json->cirru-syntax (v)
            match v
              (:string s)
                Result :ok $ assert-type s CirruNode
              (:array xs)
                let
                    init $ Result :ok $ assert-type ([]) (List CirruNode)
                    collected $ foldl xs init $ fn (acc item)
                      fn-type $ Fn
                        Result (List CirruNode) String
                        , JsonValue $ ->
                          Result (List CirruNode) String
                      match acc
                        (:err err) (Result :err err)
                        (:ok items)
                          match (json->cirru-syntax item)
                            (:ok child)
                              Result :ok $ conj items child
                            (:err err) (Result :err err)
                  match collected
                    (:ok items)
                      Result :ok $ assert-type items CirruNode
                    (:err err) (Result :err err)
              _ $ Result :err "|Source entries require an official view, syntax token tree and documentation string."
          :schema $ quote $ Fn JsonValue
            -> $ Result CirruNode String
        'json-entry->wire-map $ %{} 'CodeEntry
          :code $ quote $ defn json-entry->wire-map (v)
            let
                obj $ json-expect-object v
                init-fn $ json-expect-string $ match (get obj |init_fn)
                  (:some x) x
                  (:none) (raise "|Missing init_fn in entry")
                reload-fn $ json-expect-string $ match (get obj |reload_fn)
                  (:some x) x
                  (:none) (raise "|Missing reload_fn in entry")
                description $ json-expect-string $ match (get obj |description)
                  (:some x) x
                  (:none) (raise "|Missing description in entry")
                mode-str $ json-expect-string $ match (get obj |mode)
                  (:some x) x
                  (:none) (raise "|Missing mode in entry")
                raw-modules $ json-expect-array $ match (get obj |modules)
                  (:some x) x
                  (:none) (raise "|Missing modules in entry")
                modules $ map raw-modules $ fn (item)
                  fn-type $ Fn JsonValue $ -> schema/WireValue
                  assert-type (json-expect-string item) schema/WireValue
                target-val $ match (get obj |target)
                  (:none) (assert-type None schema/WireValue)
                  (:some t)
                    match t
                      (:null) (assert-type None schema/WireValue)
                      (:string s)
                        assert-type (to-tag s) schema/WireValue
                      _ $ raise "|Expected string or null for entry target"
                base $ assert-type ({}) (Map schema/WireValue schema/WireValue)
              -> base
                assoc (assert-type :init-fn schema/WireValue) (assert-type init-fn schema/WireValue)
                assoc (assert-type :reload-fn schema/WireValue) (assert-type reload-fn schema/WireValue)
                assoc (assert-type :modules schema/WireValue) (assert-type modules schema/WireValue)
                assoc (assert-type :mode schema/WireValue)
                  assert-type (to-tag mode-str) schema/WireValue
                assoc (assert-type :target schema/WireValue) target-val
                assoc (assert-type :description schema/WireValue) (assert-type description schema/WireValue)
          :schema $ quote $ Fn JsonValue
            -> $ Map schema/WireValue schema/WireValue
        'json-expect-array $ %{} 'CodeEntry
          :code $ quote $ defn json-expect-array (v)
            match v
              (:array xs) xs
              _ $ raise "|Expected JSON array"
          :schema $ quote $ Fn JsonValue
            -> $ List JsonValue
        'json-expect-object $ %{} 'CodeEntry
          :code $ quote $ defn json-expect-object (v)
            match v
              (:object m) m
              _ $ raise "|Expected JSON object"
          :schema $ quote $ Fn JsonValue
            -> $ Map String JsonValue
        'json-expect-string $ %{} 'CodeEntry
          :code $ quote $ defn json-expect-string (v)
            match v
              (:string s) s
              _ $ raise "|Expected JSON string"
          :schema $ quote $ Fn JsonValue (-> String)
        'json-result-envelope $ %{} 'CodeEntry
          :code $ quote $ defn json-result-envelope (ok? text)
            json:stringify $ JsonValue :object $ if ok?
              {}
                |ok $ JsonValue :bool true
                |value $ JsonValue :string text
              {}
                |ok $ JsonValue :bool false
                |error $ JsonValue :string text
          :schema $ quote $ Fn Bool String (-> String)
        'normalize-option-cirru $ %{} 'CodeEntry
          :code $ quote $ defn normalize-option-cirru (node)
            match node
              (String s) (assert-type s CirruNode)
              (List xs)
                let
                    head $ .unwrap-or (get xs 0) (assert-type | CirruNode)
                    enum-tag $ .unwrap-or (get xs 1) (assert-type | CirruNode)
                    variant $ .unwrap-or (get xs 2) (assert-type | CirruNode)
                    option-enum? $ and (cirru-leaf=? head |%::)
                      or (cirru-leaf=? enum-tag |'Option) (cirru-leaf=? enum-tag |:Option) (cirru-leaf=? enum-tag |Option)
                  if
                    and option-enum?
                      = (count xs) 3
                      or (cirru-leaf=? variant |'none) (cirru-leaf=? variant |:none)
                    assert-type |nil CirruNode
                    if
                      and option-enum?
                        = (count xs) 4
                        or (cirru-leaf=? variant |'some) (cirru-leaf=? variant |:some)
                      match (get xs 3)
                        (:some raw-inner)
                          let
                              inner $ normalize-option-cirru raw-inner
                            if (cirru-leaf=? inner |nil) (assert-type |'invalid-option-some-nil CirruNode) inner
                        (:none)
                          assert-type (map xs normalize-option-cirru) CirruNode
                      assert-type (map xs normalize-option-cirru) CirruNode
          :schema $ quote $ Fn CirruNode (-> CirruNode)
        'parse-wire-edn-json $ %{} 'CodeEntry
          :code $ quote $ defn parse-wire-edn-json (source)
            match (try-parse-cirru-list source)
              (:err err) (json-result-envelope false err)
              (:ok lines)
                let
                    normalized-lines $ map lines $ fn (line)
                      fn-type $ Fn CirruNode $ -> CirruNode
                      let
                          norm $ normalize-option-cirru line
                        match norm
                          (List _) norm
                          (String leaf)
                            assert-type
                              [] (assert-type |do CirruNode) (assert-type leaf CirruNode)
                              , CirruNode
                  match
                    edn:parse $ format-cirru normalized-lines
                    (:err err) (json-result-envelope false err)
                    (:ok edn-val)
                      json:stringify $ JsonValue :object $ {}
                        |ok $ JsonValue :bool true
                        |value $ edn-value->tagged-json edn-val
          :schema $ quote $ Fn String (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |decodes-options-maps-tags-and-receipts)
            :code $ quote $ let
                changes $ {}
                  |app.keep $ Some "|%{} 'FileEntry\n  :ns $ %{} 'NsEntry (:doc |) (:code (quote (ns app.keep)))"
                  |app.drop None
                changes-edn $ format-cirru-edn-as changes $ Map String (Option String)
                decoded $ parse-wire-edn-json changes-edn
                receipt-edn $ encode-save-receipt-edn true |md5:abc
                receipt-res $ try-parse-cirru-edn-as receipt-edn SourceSaveWire
              assert= true $ includes? decoded "|\"ok\":true"
              assert= true $ includes? decoded "|\"kind\":\"null\""
              assert=
                Result :ok $ SourceSaveWire :changed true :source-revision |md5:abc
                , receipt-res
            :tags $ #{} :unit
        'plan-namespace-changes $ %{} 'CodeEntry
          :code $ quote $ defn plan-namespace-changes (files saved-files selected templates)
            filter-map-kv (merge saved-files files)
              fn (namespace _file)
                fn-type $ Fn String schema/FileEntry $ ->
                  MapEntryDecision String $ Option String
                let
                    selected? $ match selected
                      (:some name) (= name namespace)
                      (:none) true
                    current $ get files namespace
                    previous $ get saved-files namespace
                  if
                    or (not selected?) (= current previous)
                    MapEntryDecision :drop
                    match current
                      (:none) (MapEntryDecision :keep namespace None)
                      (:some file)
                        MapEntryDecision :keep namespace $ Some $ export-cli-file file templates
          :schema $ quote $ Fn (Map String schema/FileEntry) (Map String schema/FileEntry) (Option String) (Map Tag String)
            -> $ Map String $ Option String
        'read-source-save $ %{} 'CodeEntry
          :code $ quote $ defn read-source-save (wire)
            if (:changed wire)
              SourceSave :saved $ :source-revision wire
              SourceSave :unchanged $ :source-revision wire
          :schema $ quote $ Fn SourceSaveWire (-> SourceSave)
        'restore-editor-state $ %{} 'CodeEntry
          :code $ quote $ defn restore-editor-state (project archive)
            let
                read-files $ fn (raw-files)
                  fn-type $ Fn schema/WireValue $ -> (Map String schema/FileEntry)
                  filter-map-kv
                    decode-map-as raw-files $ Map String app.schema/WireValue
                    fn (name file)
                      fn-type $ Fn String schema/WireValue $ -> (MapEntryDecision String schema/FileEntry)
                      MapEntryDecision :keep name $ schema/read-file-entry file
                default-configs $ decode-map-as schema/configs $ Map app.schema/WireValue app.schema/WireValue
                proj-configs $ decode-map-as (:configs project) (Map app.schema/WireValue app.schema/WireValue)
                merged-configs $ merge default-configs proj-configs
                base $ ->
                  decode-map-as schema/database $ Map app.schema/WireValue app.schema/WireValue
                  assoc :package $ :package project
                  assoc :files $ :files project
                  assoc :saved-files $ :files project
                  assoc :configs merged-configs
                  assoc :saved-configs merged-configs
                  assoc :entries $ :entries project
                  assoc :saved-entries $ :entries project
                  assoc :source-config $ :source-config project
                  assoc :source-revision $ :source-revision project
                  assoc :source-templates $ :source-templates project
                  assoc :source-manifest-revision $ :source-manifest-revision project
              match archive
                (:none) base
                (:some raw)
                  let
                      fields $ decode-map-as raw $ Map app.schema/WireValue app.schema/WireValue
                      revision $ match (get fields :source-revision)
                        (:some v) (decode-map-as v 'String)
                        (:none) (raise "|Missing :source-revision in archive")
                    if
                      not= revision $ :source-revision project
                      raise "|The project Snapshot changed since the editor archive was saved. Keep both files and resolve the source changes before restoring pending edits."
                      if
                        not=
                          match (get fields :source-manifest-revision)
                            (:some v) (decode-map-as v 'String)
                            (:none) (raise "|Missing :source-manifest-revision in archive")
                          :source-manifest-revision project
                        raise "|The dependency manifest changed since the editor archive was saved. Keep both files and reload before restoring pending edits."
                        let
                            files $ match (get fields :files)
                              (:some v) (read-files v)
                              (:none) (raise "|Missing :files in archive")
                            saved-files $ match (get fields :saved-files)
                              (:some saved) (read-files saved)
                              (:none) (:files project)
                            users $ match (get fields :users)
                              (:some u)
                                decode-map-as u $ Map String $ Map app.schema/WireValue app.schema/WireValue
                              (:none)
                                assert-type ({})
                                  Map String $ Map schema/WireValue schema/WireValue
                            configs $ match (get fields :configs)
                              (:some c)
                                merge default-configs $ decode-map-as c $ Map app.schema/WireValue app.schema/WireValue
                              (:none) merged-configs
                            entries $ match (get fields :entries)
                              (:some e)
                                decode-map-as e $ Map String $ Map Tag app.schema/WireValue
                              (:none) (:entries project)
                            package $ match (get fields :package)
                              (:some p) (decode-map-as p 'String)
                              (:none) (:package project)
                            saved-configs $ match (get fields :saved-configs)
                              (:some sc)
                                decode-map-as sc $ Map app.schema/WireValue app.schema/WireValue
                              (:none) merged-configs
                            saved-entries $ match (get fields :saved-entries)
                              (:some se)
                                decode-map-as se $ Map String $ Map Tag app.schema/WireValue
                              (:none) (:entries project)
                          -> base (assoc :files files) (assoc :users users) (assoc :entries entries) (assoc :package package) (assoc :configs configs) (assoc :saved-files saved-files) (assoc :saved-configs saved-configs) (assoc :saved-entries saved-entries)
          :schema $ quote $ Fn SourceProject (Option schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
          :tests $ [] $ %{} 'TestEntry
            :name |pending-edits-require-the-original-source-revision
            :code $ quote $ let
                entry $ schema/CodeEntry :doc |saved :code
                  schema/syntax->node ([] |ns |demo.main) |source 0
                  , :examples ([]) :source-entry None
                file $ schema/FileEntry :ns entry :defs ({}) :source-view None
                project $ SourceProject :package |demo :files
                  {} $ |demo.main file
                  , :configs
                    {} $ :version |1.0.0
                    , :entries ({}) :source-config "|{\"keep\": \"all entry metadata\"}" :source-revision |fixture-revision :source-templates ({}) :source-manifest-revision |fixture-manifest
                edited $ struct-with file $ :ns
                  struct-with entry $ :doc |pending
                archive $ {} (:source-revision |fixture-revision)
                  :files $ {} $ |demo.main edited
                  :users $ {} $ |fixture
                    {} $ :nickname "|合成成员"
                  :source-manifest-revision |fixture-manifest
                restored $ restore-editor-state project $ Some
                  .unwrap $ try-parse-cirru-edn-as (format-cirru-edn archive) app.schema/WireValue
                rejected? $ try
                  do
                    restore-editor-state project $ Some $ assoc archive :source-revision |other-revision
                    , false
                  fn (_error) true
                historical $ struct-with file $ :ns
                  struct-with entry $ :code $ schema/syntax->node ([] |ns |demo.main) |historical-author 21
                manifest-rejected? $ try
                  do
                    restore-editor-state project $ Some $ assoc archive :source-manifest-revision |other-manifest
                    , false
                  fn (_error) true
              assert= true rejected?
              assert=
                Some $ :source-config project
                get restored :source-config
              assert=
                Some $ :files project
                get restored :saved-files
              assert=
                Some $ {} $ |demo.main edited
                get restored :files
              assert= (:files project)
                .unwrap $ get (restore-editor-state project None) :files
              assert=
                Some $ {} $ |demo.main historical
                get
                  restore-editor-state project $ Some $ assoc archive :saved-files
                    {} $ |demo.main historical
                  , :saved-files
              assert= true manifest-rejected?
            :tags $ #{} :unit
        'update-source-entry-json $ %{} 'CodeEntry
          :code $ quote $ defn update-source-entry-json (source-view syntax-json doc)
            match (json:parse syntax-json)
              (:err err) (json-result-envelope false err)
              (:ok raw-syntax)
                match (json->cirru-syntax raw-syntax)
                  (:err err) (json-result-envelope false err)
                  (:ok syntax-node)
                    match (try-parse-cirru-list source-view)
                      (:err _) (json-result-envelope false "|Expected an official NsEntry or CodeEntry view.")
                      (:ok lines)
                        if
                          not= (count lines) 1
                          json-result-envelope false "|Expected an official NsEntry or CodeEntry view."
                          match (first lines)
                            (:none) (json-result-envelope false "|Expected an official NsEntry or CodeEntry view.")
                            (:some first-line)
                              match first-line
                                (List expr)
                                  let
                                      head $ .unwrap-or (get expr 0) (assert-type | CirruNode)
                                      tag-leaf $ .unwrap-or (get expr 1) (assert-type | CirruNode)
                                      kind-opt $ if (cirru-leaf=? tag-leaf |'NsEntry) (Some |NsEntry)
                                        if (cirru-leaf=? tag-leaf |'CodeEntry) (Some |CodeEntry) None
                                    if
                                      not $ cirru-leaf=? head |%{}
                                      json-result-envelope false "|Expected an official NsEntry or CodeEntry view."
                                      match kind-opt
                                        (:none) (json-result-envelope false "|Expected an official NsEntry or CodeEntry view.")
                                        (:some kind-name)
                                          let
                                              fields $ cirru-struct-fields expr kind-name
                                              valid-code? $ match (get fields |:code)
                                                (:some code-field)
                                                  match code-field
                                                    (List code-items)
                                                      match (get code-items 0)
                                                        (:some h)
                                                          and
                                                            &>= (count code-items) 2
                                                            cirru-leaf=? h |quote
                                                        (:none) false
                                                    _ false
                                                (:none) false
                                            if (not valid-code?) (json-result-envelope false "|Expected an official NsEntry or CodeEntry view.")
                                              let
                                                  code-node $ assert-type
                                                    [] (assert-type |quote CirruNode) syntax-node
                                                    , CirruNode
                                                  doc-node $ assert-type (str ||| doc) CirruNode
                                                  with-code $ cirru-struct-set-field expr |:code code-node
                                                  with-doc $ cirru-struct-set-field with-code |:doc doc-node
                                                json-result-envelope true $ format-cirru $ [] (assert-type with-doc CirruNode)
                                _ $ json-result-envelope false "|Expected an official NsEntry or CodeEntry view."
          :schema $ quote $ Fn String String String (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |preserves-metadata-and-rejects-non-entries)
            :code $ quote $ let
                view "|%{} 'CodeEntry (:doc |old-doc)\n  :code $ quote $ def demo 1\n  :examples $ [] $ quote $ demo"
                updated-raw $ update-source-entry-json view "|[\"defn\",\"demo\",[\"x\"],\"x\"]" |new-doc
                bad-raw $ update-source-entry-json "|%{} 'FileEntry (:ns ({}))" "|[\"ns\",\"a.b\"]" |doc
              assert= true $ includes? updated-raw "|\"ok\":true"
              assert= true $ includes? updated-raw |new-doc
              assert= true $ includes? updated-raw |:examples
              assert= true $ includes? bad-raw "|\"ok\":false"
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.source $ :require (app.schema :as schema)
          app.util :refer $ cirru->tree
    'app.storage $ %{} 'FileEntry
      :defs $ {}
        'load-project-state! $ %{} 'CodeEntry
          :code $ quote $ defn load-project-state! (snapshot)
            let
                project $ read-source-project! snapshot
                read-archive $ js-cast readEditorArchive $ Fn String
                  -> $ JsNullish String
                contents $ read-archive snapshot
                archive $ match (js-nullish->option contents)
                  (:none) None
                  (:some text)
                    match
                      try-parse-cirru-edn-as text $ Map app.schema/WireValue app.schema/WireValue
                      (:ok parsed)
                        Some $ assert-type parsed app.schema/WireValue
                      (:err err)
                        raise $ str "|Failed to parse editor archive: " err
              recover-project-state project archive
          :schema $ quote $ Fn String
            -> $ Map app.schema/WireValue app.schema/WireValue
            :features :io :js-ffi
        'read-source-project! $ %{} 'CodeEntry
          :code $ quote $ defn read-source-project! (snapshot)
            let
                read-fn $ js-cast readSnapshotEdn $ Fn String (-> String)
              source/import-cli-project (read-fn snapshot) |source 0
          :schema $ quote $ Fn String (-> source/SourceProject) (:features :io :js-ffi)
        'recover-project-state $ %{} 'CodeEntry
          :code $ quote $ defn recover-project-state (project archive)
            match archive
              (:none) (source/restore-editor-state project None)
              (:some raw)
                let
                    fields $ decode-map-as raw $ Map app.schema/WireValue app.schema/WireValue
                    revision $ match (get fields :source-revision)
                      (:some v) (decode-map-as v String)
                      (:none) (raise "|Missing :source-revision in archive")
                    manifest $ match (get fields :source-manifest-revision)
                      (:some v) (decode-map-as v String)
                      (:none) (raise "|Missing :source-manifest-revision in archive")
                  if
                    and
                      = revision $ :source-revision project
                      = manifest $ :source-manifest-revision project
                    source/restore-editor-state project archive
                    do
                      when
                        not $ and (contains? fields :files) (contains? fields :configs) (contains? fields :entries) (contains? fields :saved-files) (contains? fields :saved-configs) (contains? fields :saved-entries) (contains? fields :package)
                        raise "|Cannot recover editor changes without their saved baseline. The original archive was preserved."
                      when
                        not=
                          match (get fields :package)
                            (:some v) (decode-map-as v String)
                            (:none) (raise "|Missing :package in archive")
                          :package project
                        raise "|The project package changed; the original editor archive was preserved."
                      let
                          baseline-project $ struct-with project (:source-revision revision) (:source-manifest-revision manifest)
                          archived $ source/restore-editor-state baseline-project archive
                        match (watcher/try-file-change archived project |recovery |recovery 0)
                          (:ok merged) merged
                          (:err _error) (assoc archived :recovery-mode true)
          :schema $ quote $ Fn source/SourceProject (Option app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |rebase-preserves-pending-and-rejects-conflicts)
            :code $ quote $ let
                entry $ app.schema/CodeEntry :doc |saved :code
                  app.schema/syntax->node ([] |ns |demo.main) |source 0
                  , :examples ([]) :source-entry None
                original $ app.schema/FileEntry :ns entry :defs ({}) :source-view None
                pending $ struct-with original $ :ns
                  struct-with entry $ :doc |pending
                changed $ struct-with original $ :ns
                  struct-with entry $ :doc |changed
                project $ source/SourceProject :package |demo :files
                  {} (|demo.main original) (|other original)
                  , :configs ({}) :entries ({}) :source-config |config :source-revision |new-revision :source-templates ({}) :source-manifest-revision |new-manifest
                configs $ merge app.schema/configs $ {}
                archive $ {} (:package |demo) (:source-revision |old-revision) (:source-manifest-revision |old-manifest)
                  :files $ {} (|demo.main pending) (|other original)
                  :saved-files $ {} (|demo.main original) (|other original)
                  :configs configs
                  :saved-configs configs
                  :entries $ {}
                  :saved-entries $ {}
                  :users $ {}
                incoming $ struct-with project $ :files
                  {} (|demo.main original) (|other changed)
                loaded $ .unwrap $ try-parse-cirru-edn-as (format-cirru-edn archive) app.schema/WireValue
                restored $ recover-project-state incoming $ Some loaded
                files $ decode-map-as
                  .unwrap $ get restored :files
                  Map String app.schema/FileEntry
              assert= (Some pending) (get files |demo.main)
              assert= (Some changed) (get files |other)
              assert= (Some |new-revision) (get restored :source-revision)
              let
                  conflict $ recover-project-state
                    struct-with project $ :files $ {} (|demo.main changed) (|other original)
                    Some loaded
                  conflict-files $ decode-map-as
                    .unwrap $ get conflict :files
                    Map String app.schema/FileEntry
                assert= (Some true) (get conflict :recovery-mode)
                assert= (Some pending) (get conflict-files |demo.main)
                assert= (Some |old-revision) (get conflict :source-revision)
              assert= true $ try
                do
                  recover-project-state project $ Some $ dissoc archive :saved-files
                  , false
                fn (_error) true
            :tags $ #{} :unit
        'save-editor-state! $ %{} 'CodeEntry
          :code $ quote $ defn save-editor-state! (snapshot db)
            when
              not= (get db :recovery-mode) (Some true)
              let
                  write-archive! $ js-cast writeEditorArchive $ Fn String String (-> Unit)
                write-archive! snapshot $ format-cirru-edn $ source/editor-archive-state db
            , &unit
          :schema $ quote $ Fn String (Map app.schema/WireValue app.schema/WireValue) (-> Unit) (:features :js-ffi)
        'save-project! $ %{} 'CodeEntry
          :code $ quote $ defn save-project! (snapshot db selected)
            when
              = (get db :recovery-mode) (Some true)
              raise "|Recovery view cannot save to the changed project. Copy pending edits to a separate location."
            let
                revision $ match (get db :source-revision)
                  (:some v) (decode-map-as v 'String)
                  (:none) (raise "|Missing :source-revision in db")
                files $ match (get db :files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none) (raise "|Missing :files in db")
                saved-files $ match (get db :saved-files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none) (raise "|Missing :saved-files in db")
                templates $ match (get db :source-templates)
                  (:some v)
                    decode-map-as v $ Map Tag String
                  (:none) (raise "|Missing :source-templates in db")
                configs $ match (get db :configs)
                  (:some v)
                    decode-map-as v $ Map app.schema/WireValue app.schema/WireValue
                  (:none) (raise "|Missing :configs in db")
                entries $ match (get db :entries)
                  (:some v)
                    decode-map-as v $ Map String $ Map app.schema/WireValue app.schema/WireValue
                  (:none) (raise "|Missing :entries in db")
                changes $ source/plan-namespace-changes files saved-files selected templates
                settings $ -> (app.util/empty-wire-map) (assoc :configs configs) (assoc :entries entries)
                write-fn $ js-cast writeProjectChangesEdn $ Fn String String String String (-> String)
                raw-text $ write-fn snapshot revision
                  format-cirru-edn-as changes $ Map String $ Option String
                  format-cirru-edn settings
              match (try-parse-cirru-edn-as raw-text source/SourceSaveWire)
                (:ok wire) (source/read-source-save wire)
                (:err err)
                  raise $ str "|Failed to parse save receipt: " err
          :schema $ quote $ Fn String (Map app.schema/WireValue app.schema/WireValue) (Option String) (-> source/SourceSave) (:features :js-ffi)
          :tests $ [] $ %{} 'TestEntry (:name |recovery-view-blocks-save)
            :code $ quote $ assert= true
              try
                do
                  save-project! |unused
                    {} $ :recovery-mode true
                    , None
                  , false
                fn (error)
                  includes? (str error) "|Recovery view cannot save to the changed project."
            :tags $ #{} :unit
        'save-source-files! $ %{} 'CodeEntry
          :code $ quote $ defn save-source-files! (snapshot revision files saved-files selected templates)
            write-namespace-changes! snapshot revision $ source/plan-namespace-changes files saved-files selected templates
          :schema $ quote $ Fn String String (Map String app.schema/FileEntry) (Map String app.schema/FileEntry) (Option String) (Map Tag String) (-> source/SourceSave) (:features :js-ffi)
        'write-namespace-changes! $ %{} 'CodeEntry
          :code $ quote $ defn write-namespace-changes! (snapshot revision changes)
            let
                write-fn $ js-cast writeSnapshotChangesEdn $ Fn String String String (-> String)
                raw-text $ write-fn snapshot revision $ format-cirru-edn-as changes
                  Map String $ Option String
              match (try-parse-cirru-edn-as raw-text source/SourceSaveWire)
                (:ok wire) (source/read-source-save wire)
                (:err err)
                  raise $ str "|Failed to parse namespace save receipt: " err
          :schema $ quote $ Fn String String
            Map String $ Option String
            -> source/SourceSave
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.storage $ :require (app.source :as source)
          |../snapshot-cli.mjs :refer $ readSnapshotEdn writeSnapshotChangesEdn writeProjectChangesEdn readEditorArchive writeEditorArchive
          app.updater.watcher :as watcher
          app.util :as app-util
          app.schema :as app-schema
    'app.style $ %{} 'FileEntry
      :defs $ {}
        'button $ %{} 'CodeEntry
          :code $ quote $ defstyle button
            {}
              |& $ {}
                :background-color $ hsl 0 0 100 0
                :text-decoration :underline
                :color $ hsl 0 0 100 0.4
                :min-width 40
                :vertical-align :middle
                :border :none
                :min-width 80
                :line-height |30px
                :font-size 14
                :text-align :center
                :padding "|0 8px"
                :outline :none
                :cursor :pointer
                :transition-duration |200ms
              |&:hover $ {} $ :color (hsl 0 0 100 0.6)
          :schema $ quote String
        'input $ %{} 'CodeEntry
          :code $ quote $ defstyle input
            {} $ |& $ merge ui/input
              {}
                :background-color $ hsl 0 0 100 0.16
                :color $ hsl 0 0 100
                :font-family |Menlo,monospace
                :border |none
          :schema $ quote String
        'inspector $ %{} 'CodeEntry
          :code $ quote $ def inspector
            {} (:opacity 0.9)
              :background-color $ hsl 0 0 90
              :color :black
          :schema $ quote $ Map Tag respo.schema/CssValue
        'title $ %{} 'CodeEntry
          :code $ quote $ defstyle title
            {} $ |& $ {} (:font-family ui/font-fancy) (:font-size 18) (:font-weight 100)
              :color $ hsl 0 0 80
          :schema $ quote String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.style $ :require (respo-ui.core :as ui)
          respo.util.format :refer $ hsl
          respo.css :refer $ defstyle
    'app.theme $ %{} 'FileEntry
      :defs $ {}
        'base-style-expr $ %{} 'CodeEntry
          :code $ quote $ defn base-style-expr (theme)
            match theme (:star-trail star-trail/css-expr) (:curves curves/css-expr) (:beginner beginner/css-expr) (_ |css-expr-unknown)
          :schema $ quote $ Fn Tag (-> String)
        'base-style-leaf $ %{} 'CodeEntry
          :code $ quote $ defn base-style-leaf (theme)
            match theme (:star-trail star-trail/css-leaf) (:curves curves/css-leaf) (:beginner beginner/css-leaf) (_ |css-leaf-unknown)
          :schema $ quote $ Fn Tag (-> String)
        'decide-expr-theme $ %{} 'CodeEntry
          :code $ quote $ defn decide-expr-theme
            expr has-others? focused? focus-in? tail? layout-mode length depth theme
            match theme
              :star-trail $ star-trail/decide-expr-style expr has-others? focused? focus-in? tail? layout-mode length depth
              :curves $ curves/decide-expr-style expr has-others? focused? focus-in? tail? layout-mode length depth
              :beginner $ beginner/decide-expr-style expr has-others? focused? focus-in? tail? layout-mode length depth
              _ $ {}
          :schema $ quote $ Fn app.schema/CirruExprShape Bool Bool Bool Bool Tag Number Number Tag
            -> $ Map Tag respo.schema/CssValue
        'decide-leaf-theme $ %{} 'CodeEntry
          :code $ quote $ defn decide-leaf-theme (text focused? first? by-other? theme)
            match theme
              :star-trail $ star-trail/decide-leaf-style text focused? first? by-other?
              :curves $ curves/decide-leaf-style text focused? first? by-other?
              :beginner $ beginner/decide-leaf-style text focused? first? by-other?
              _ $ {}
          :schema $ quote $ Fn String Bool Bool Bool Tag
            -> $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.theme $ :require (app.theme.star-trail :as star-trail) (app.theme.curves :as curves) (app.theme.beginner :as beginner)
    'app.theme.beginner $ %{} 'FileEntry
      :defs $ {}
        'css-expr $ %{} 'CodeEntry
          :code $ quote $ def css-expr star-trail/css-expr
          :schema $ quote String
        'css-leaf $ %{} 'CodeEntry
          :code $ quote $ def css-leaf star-trail/css-leaf
          :schema $ quote String
        'decide-expr-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-expr-style (expr has-others? focused? focus-in? tail? layout-mode length depth)
            merge
              star-trail/decide-expr-style expr has-others? focused? focus-in? tail? layout-mode length depth
              , style-expr-beginner
          :schema $ quote $ Fn app.schema/CirruExprShape Bool Bool Bool Bool Tag Number Number
            -> $ Map Tag respo.schema/CssValue
        'decide-leaf-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-leaf-style (text focused? first? by-other?)
            merge $ star-trail/decide-leaf-style text focused? first? by-other?
          :schema $ quote $ Fn String Bool Bool Bool
            -> $ Map Tag respo.schema/CssValue
        'style-expr-beginner $ %{} 'CodeEntry
          :code $ quote $ def style-expr-beginner
            {} $ :outline $ str "|1px solid " (hsl 200 80 70 0.2)
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.theme.beginner $ :require (app.theme.star-trail :as star-trail)
          respo.util.format :refer $ hsl
    'app.theme.curves $ %{} 'FileEntry
      :defs $ {}
        'css-expr $ %{} 'CodeEntry
          :code $ quote $ def css-expr star-trail/css-expr
          :schema $ quote String
        'css-leaf $ %{} 'CodeEntry
          :code $ quote $ def css-leaf star-trail/css-leaf
          :schema $ quote String
        'decide-expr-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-expr-style (expr has-others? focused? focus-in? tail? layout-mode length depth)
            let
                base $ assert-type
                  {} (:border-radius |16px) (:display :inline-block) (:border-width "|0 1px")
                    :border-color $ hsl 0 0 80 0.5
                    :padding "|4px 8px"
                  Map Tag respo.schema/CssValue
              if focused?
                assoc base :border-color $ hsl 0 0 100 0.8
                , base
          :schema $ quote $ Fn app.schema/CirruExprShape Bool Bool Bool Bool Tag Number Number
            -> $ Map Tag respo.schema/CssValue
        'decide-leaf-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-leaf-style (text focused? first? by-other?)
            merge (star-trail/decide-leaf-style text focused? first? by-other?) ({})
          :schema $ quote $ Fn String Bool Bool Bool
            -> $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.theme.curves $ :require (app.theme.star-trail :as star-trail)
          respo.util.format :refer $ hsl
          respo.css :refer $ defstyle
    'app.theme.star-trail $ %{} 'FileEntry
      :defs $ {}
        'RegexHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RegexHost
            .test $ Fn app.theme.star-trail/RegexHost String $ -> Bool
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
          :schema $ quote Trait
        'base-style-expr $ %{} 'CodeEntry
          :code $ quote $ defn base-style-expr () css-expr
          :schema $ quote $ Fn (-> String)
        'base-style-leaf $ %{} 'CodeEntry
          :code $ quote $ defn base-style-leaf () style-leaf
          :schema $ quote $ Fn
            -> $ Map Tag respo.schema/CssValue
        'css-expr $ %{} 'CodeEntry
          :code $ quote $ defstyle css-expr
            {} $ |$0 $ {} (:border-width "|0 0 0px 1px") (:border-style :solid) (:min-height 24) (:outline :none) (:padding-left 10) (:font-family |Menlo,monospace) (:font-size 13) (:margin-bottom 2) (:margin-right 1) (:margin-left 8) (:line-height |1em) (:border-radius |8px) (:transition-duration |200ms) (:transition-property |background,opacity,border-color)
              :border-color $ hsl 200 100 76 0.5
          :schema $ quote String
        'css-leaf $ %{} 'CodeEntry
          :code $ quote $ defstyle css-leaf
            {} $ |$0 style-leaf
          :schema $ quote String
        'decide-expr-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-expr-style (expr has-others? focused? focus-in? tail? layout-mode length depth)
            -> ({})
              merge-style-if has-others? $ {} $ :border-color (hsl 0 0 100 0.6)
              merge-style-if focused? $ {} $ :border-color (hsl 0 0 100 0.9)
              merge-style-if focus-in? $ {} $ :opacity 1
              merge-style-if
                and (> length 0) (not tail?) (not= layout-mode :block)
                , style-expr-simple
              merge-style-if tail? style-expr-tail
          :schema $ quote $ Fn app.schema/CirruExprShape Bool Bool Bool Bool Tag Number Number
            -> $ Map Tag respo.schema/CssValue
        'decide-leaf-style $ %{} 'CodeEntry
          :code $ quote $ defn decide-leaf-style (text focused? first? by-other?)
            let
                has-blank? $ or (= text |) (&str:includes? text "| ")
                best-width $ + 8 $ text-width* text leaf-font-size leaf-font-family
                max-width 240
              ->
                {} $ :width $ &max 9 (&min best-width max-width)
                merge-style-if first? $ {} $ :color (hsl 40 85 60)
                merge-style-if (starts-with? text |:)
                  {} $ :color $ hsl 240 30 64
                merge-style-if
                  or (starts-with? text ||) (starts-with? text "|\"")
                  {} $ :color $ hsl 120 60 56
                merge-style-if (starts-with? text "|#\"")
                  {} $ :color $ hsl 300 60 56
                merge-style-if
                  or (= text |true) (= text |false)
                  {} $ :color $ hsl 250 50 60
                merge-style-if (= text |nil)
                  {} $ :color $ hsl 310 60 40
                merge-style-if (> best-width max-width) style-partial
                merge-style-if (&str:includes? text &newline) style-big
                merge-style-if (number-prefix? text) style-number
                merge-style-if has-blank? style-space
                merge-style-if (or focused? by-other?) style-highlight
          :schema $ quote $ Fn String Bool Bool Bool
            -> $ Map Tag respo.schema/CssValue
        'leaf-font-family $ %{} 'CodeEntry
          :code $ quote $ def leaf-font-family ui/font-code
          :schema $ quote String
        'leaf-font-size $ %{} 'CodeEntry
          :code $ quote $ def leaf-font-size 14
          :schema $ quote Number
        'merge-style-if $ %{} 'CodeEntry
          :code $ quote $ defn merge-style-if (base condition extra)
            if condition (merge base extra) base
          :schema $ quote $ Fn (Map Tag respo.schema/CssValue) Bool (Map Tag respo.schema/CssValue)
            -> $ Map Tag respo.schema/CssValue
        'number-prefix? $ %{} 'CodeEntry
          :code $ quote $ defn number-prefix? (text)
            let
                pattern $ js-cast (calcit.js/new js/RegExp |^-?\d) 'app.theme.star-trail/RegexHost
              .test pattern text
          :schema $ quote $ Fn String (-> Bool) (:features :js-ffi)
        'style-big $ %{} 'CodeEntry
          :code $ quote $ def style-big
            {} $ :border-right $ str "|16px solid " (hsl 0 0 30)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-expr-simple $ %{} 'CodeEntry
          :code $ quote $ def style-expr-simple
            {} (:display :inline-block) (:border-width "|0 0 1px 0") (:min-width 32) (:padding-left 11) (:padding-right 11) (:padding-bottom -1) (:vertical-align :top)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-expr-tail $ %{} 'CodeEntry
          :code $ quote $ def style-expr-tail
            {} (:display :inline-block) (:vertical-align :top) (:padding-left 10)
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-highlight $ %{} 'CodeEntry
          :code $ quote $ def style-highlight
            {} $ :background-color $ hsl 0 0 100 0.2
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-leaf $ %{} 'CodeEntry
          :code $ quote $ def style-leaf
            {} (:line-height |24px) (:height 24) (:margin "|1px 1px") (:padding "|0px 4px") (:background-color :transparent) (:min-width 8) (:font-family leaf-font-family) (:font-size leaf-font-size) (:vertical-align :baseline) (:text-align :left) (:border-width "|1px 1px 1px 1px") (:resize :none) (:white-space :nowrap) (:outline :none) (:border :none) (:border-radius |6px) (:transition-duration |100ms) (:transition-property |background,opacity,border-color)
              :color $ hsl 200 14 60
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-number $ %{} 'CodeEntry
          :code $ quote $ def style-number
            {} $ :color $ hsl 0 70 40
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-partial $ %{} 'CodeEntry
          :code $ quote $ def style-partial
            {}
              :border-right $ str "|8px solid " $ hsl 0 0 30
              :padding-right 0
          :schema $ quote $ Map Tag respo.schema/CssValue
        'style-space $ %{} 'CodeEntry
          :code $ quote $ def style-space
            {} $ :background-color $ hsl 0 0 100 0.12
          :schema $ quote $ Map Tag respo.schema/CssValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.theme.star-trail $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          app.polyfill :refer $ text-width*
          app.style :as style
          respo.css :refer $ defstyle
    'app.twig.container $ %{} 'FileEntry
      :defs $ {} $ 'twig-container
        %{} 'CodeEntry
          :code $ quote $ defn twig-container (db session)
            let
                user-id $ app.schema/read-optional-text $ get session :user-id
                logged-in? $ .some? user-id
                route $ app.updater.router/read-route $ .unwrap-or (get session :router) (app.schema/RouterView :files)
                watching? $ match route
                  (:watching _sid) true
                  _ false
                sessions $ decode-map-as
                  .unwrap-or (get db :sessions) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                users $ decode-map-as
                  .unwrap-or (get db :users) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                files $ decode-map-as
                  .unwrap-or (get db :files) (app.util/empty-wire-map)
                  Map String app.schema/FileEntry
                old-files $ decode-map-as
                  .unwrap-or (get db :saved-files) (app.util/empty-wire-map)
                  Map String app.schema/FileEntry
                writer $ decode-map-as
                  .unwrap-or (get session :writer) (app.util/empty-wire-map)
                  Map app.schema/WireValue app.schema/WireValue
                sid $ decode-map-as
                  .unwrap-or (get session :id) |
                  , 'String
              if (or logged-in? watching?)
                assoc
                  assoc
                    assoc
                      assoc
                        assoc
                          assoc (app.util/empty-wire-map) :session $ dissoc session :router
                          , :logged-in? logged-in?
                        , :user $ app.twig.user/session-user users session
                      , :router $ match route
                        (:files)
                          app.schema/RouterPayload :files $ decode-map-as
                            twig-page-files files
                              app.schema/read-optional-text $ get writer :selected-ns
                              , old-files
                                app.schema/read-optional-text $ get writer :draft-ns
                                , sessions sid $ decode-map-as
                                  .unwrap-or (get db :source-templates) (app.util/empty-wire-map)
                                  Map Tag String
                            , app.schema/WireValue
                        (:graph)
                          app.schema/RouterPayload :graph $ decode-map-as
                            assoc
                              assoc
                                assoc
                                  assoc
                                    assoc (app.util/empty-wire-map) :package $ .unwrap-or (get db :package) |
                                    , :configs $ .unwrap-or (get db :configs) (app.util/empty-wire-map)
                                  , :deps-dict $ .unwrap-or (get db :deps-dict) (app.util/empty-wire-map)
                                , :entries $ .unwrap-or (get db :entries) (app.util/empty-wire-map)
                              , :writer writer
                            , app.schema/WireValue
                        (:editor)
                          app.schema/RouterPayload :editor $ decode-map-as
                            twig-page-editor files old-files sessions users writer sid $ decode-map-as
                              .unwrap-or (get db :usages-dict) (app.util/empty-wire-map)
                              Map app.schema/WireValue app.schema/WireValue
                            , app.schema/WireValue
                        (:profile)
                          app.schema/RouterPayload :profile $ decode-map-as
                            assoc (app.util/empty-wire-map) :members $ twig-page-members sessions users
                            , app.schema/WireValue
                        (:search)
                          app.schema/RouterPayload :search $ decode-map-as (twig-search files) app.schema/WireValue
                        (:watching peer-id)
                          app.schema/RouterPayload :watching $ decode-map-as
                            .map (get sessions peer-id)
                              fn (peer)
                                fn-type $ Fn (Map app.schema/WireValue app.schema/WireValue)
                                  -> $ Map app.schema/WireValue app.schema/WireValue
                                twig-watching peer sid files users
                            , app.schema/WireValue
                        (:configs)
                          app.schema/RouterPayload :configs $ decode-map-as
                            assoc
                              assoc (app.util/empty-wire-map) :configs $ .unwrap-or (get db :configs) (app.util/empty-wire-map)
                              , :entries $ .unwrap-or (get db :entries) (app.util/empty-wire-map)
                            , app.schema/WireValue
                    , :stats $ assoc (app.util/empty-wire-map) :members-count $ count sessions
                  , :recovery-mode $ = (get db :recovery-mode) (Some true)
                assoc
                  assoc
                    assoc
                      assoc (app.util/empty-wire-map) :session session
                      , :logged-in? false
                    , :stats $ assoc (app.util/empty-wire-map) :members-count 0
                  , :recovery-mode $ = (get db :recovery-mode) (Some true)
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |guest-watching-missing-peer-and-public-frame)
            :code $ quote $ let
                peer $ {} (:id |peer) (:user-id |user)
                  :router $ app.schema/RouterView :editor
                  :writer $ {}
                    :stack $ []
                    :pointer 0
                guest $ {} (:id |viewer) (:user-id None)
                  :router $ app.schema/RouterView :watching |peer
                  :writer $ {}
                db $ {}
                  :files $ {}
                  :saved-files $ {}
                  :sessions $ {} $ |peer peer
                  :users $ {} $ |user
                    {} (:nickname |Public) (:password |synthetic-private)
                frame $ twig-container db guest
                restored $ .unwrap $ try-parse-cirru-edn-as (format-cirru-edn frame) (Map app.schema/WireValue app.schema/WireValue)
                public $ match
                  decode-map-as
                    .unwrap $ get restored :router
                    , app.schema/RouterPayload
                  (:watching value)
                    .unwrap $ app.comp.watching/read-watching-frame value
                  _ $ raise |Expected-watching-route
                missing $ twig-container
                  assoc db :sessions $ {}
                  , guest
                missing-peer? $ match
                  decode-map-as
                    .unwrap $ get missing :router
                    , app.schema/RouterPayload
                  (:watching value)
                    .none? $ app.comp.watching/read-watching-frame value
                  _ false
                login $ twig-container db $ assoc guest :router (app.schema/RouterView :files)
              assert= false $ .unwrap $ get frame :logged-in?
              assert= true missing-peer?
              assert= None $ get login :router
              assert= None $ get
                decode-map-as
                  .unwrap $ get public :member
                  Map Tag app.schema/WireValue
                , :password
              assert= true $ .some? $ app.comp.watching/read-watching-frame public
              assert= None $ app.comp.watching/read-watching-frame None
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.container $ :require
          app.twig.user :refer $ twig-user
          app.twig.page-files :refer $ twig-page-files
          app.twig.page-editor :refer $ twig-page-editor
          app.twig.page-members :refer $ twig-page-members
          app.twig.search :refer $ twig-search
          app.twig.watching :refer $ twig-watching
          app.updater.analyze :refer $ parse-all-deps
          app.util :as app-util
          app.schema :as app-schema
    'app.twig.member $ %{} 'FileEntry
      :defs $ {}
        'read-router-tag $ %{} 'CodeEntry
          :code $ quote $ defn read-router-tag (router)
            match (try-decode-map-as router app.schema/RouterView)
              (:ok view)
                match view
                  (:files) :files
                  (:graph) :graph
                  (:editor) :editor
                  (:profile) :profile
                  (:search) :search
                  (:configs) :configs
                  (:watching _sid) :watching
                  (:login) :login
                  (:unknown) :unknown
              (:err _e)
                match (try-decode-map-as router router/Route)
                  (:ok route)
                    match route
                      (:files) :files
                      (:graph) :graph
                      (:editor) :editor
                      (:profile) :profile
                      (:search) :search
                      (:configs) :configs
                      (:watching _sid) :watching
                  (:err _e2)
                    match
                      .parse-cirru-list $ format-cirru-edn router
                      (:ok lines)
                        match (first lines)
                          (:some line)
                            match line
                              (List tokens)
                                if
                                  or
                                    = (first tokens) (Some |::)
                                    = (first tokens) (Some |%::)
                                  match (get tokens 1)
                                    (:some head-node)
                                      match head-node
                                        (String raw-tag)
                                          to-tag $ -> raw-tag (.strip-prefix |') (.strip-prefix |:)
                                        (List _nested) (raise |Expected-session-router)
                                    (:none) (raise |Expected-session-router)
                                  raise |Expected-session-router
                              (String _leaf) (raise |Expected-session-router)
                          (:none) (raise |Expected-session-router)
                      (:err _e3) (raise |Expected-session-router)
          :schema $ quote $ Fn Input (-> Tag) (:generics Input)
        'twig-member $ %{} 'CodeEntry
          :code $ quote $ defn twig-member (session user)
            let
                router $ .unwrap-or (get session :router) (app.schema/RouterView :files)
                page $ read-router-tag router
                member $ -> (app.util/empty-wire-map)
                  assoc :user $ app.twig.user/twig-user user
                  assoc :bookmark $ app.util/to-bookmark $ get session :writer
                  assoc :page page
              match (get session :nickname)
                (:none) (assoc member :nickname None)
                (:some value) (assoc member :nickname value)
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry
            :name |public-member-excludes-password-and-keeps-bookmark
            :code $ quote $ let
                bookmark $ app.bookmark/%bookmark :def |demo.main |render $ [] |1
                session $ {} (:user-id |fixture)
                  :router $ :: :editor
                  :writer $ {} (:pointer 0)
                    :stack $ [] bookmark
                user $ {} (:nickname "|合成成员") (:password |synthetic-secret)
                member $ twig-member session user
                public-user $ decode-map-as
                  .unwrap $ get member :user
                  Map Tag Dynamic
              assert= false $ contains? public-user :password
              assert= (Some "|合成成员") (get public-user :nickname)
              assert= (Some :editor) (get member :page)
              assert= (Some bookmark)
                .unwrap $ get member :bookmark
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.member $ :require (app.util :as app-util) (app.schema :as app-schema) (app.updater.router :as router)
    'app.twig.page-editor $ %{} 'FileEntry
      :defs $ {}
        'CollaboratorField $ %{} 'CodeEntry
          :code $ quote $ defunion CollaboratorField String (List String)
          :schema $ quote UnionDef
        'NamespaceChoicesField $ %{} 'CodeEntry
          :code $ quote $ defunion NamespaceChoicesField
            Map String $ List String
            Set String
          :schema $ quote UnionDef
        'bookmark-entry $ %{} 'CodeEntry
          :code $ quote $ defn bookmark-entry (files bookmark)
            match
              get files $ app.bookmark/get-namespace bookmark
              (:none) None
              (:some file)
                match bookmark
                  (:ns _namespace _focus)
                    Some $ :ns file
                  (:def _namespace name _focus)
                    get (:defs file) name
          :schema $ quote $ Fn (Map String app.schema/FileEntry) app.bookmark/%bookmark
            -> $ Option app.schema/CodeEntry
        'collaborators $ %{} 'CodeEntry
          :code $ quote $ defn collaborators (sessions users bookmark session-id)
            filter-map-kv sessions $ fn (sid session)
              fn-type $ Fn String (Map app.schema/WireValue app.schema/WireValue)
                -> $ MapEntryDecision String $ Map Tag CollaboratorField
              if (= sid session-id) (MapEntryDecision :drop)
                match
                  decode-map-as
                    .unwrap-or (get session :router) (app.schema/RouterView :files)
                    , app.schema/RouterView
                  (:editor)
                    match
                      app.util/to-bookmark $ get session :writer
                      (:some candidate)
                        if (= candidate bookmark)
                          let
                              user $ app.twig.user/session-user users session
                            MapEntryDecision :keep sid $ {}
                              :focus $ app.bookmark/get-focus candidate
                              :nickname $ .unwrap-or
                                app.schema/read-optional-text $ get user :nickname
                                , |Someone
                              :session-id sid
                          MapEntryDecision :drop
                      (:none) (MapEntryDecision :drop)
                  _ $ MapEntryDecision :drop
          :schema $ quote $ Fn
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map String $ Map app.schema/WireValue app.schema/WireValue
            , app.bookmark/%bookmark String
              -> $ Map String $ Map Tag CollaboratorField
        'import-rule-entry $ %{} 'CodeEntry
          :code $ quote $ defn import-rule-entry (rule)
            match rule
              (List fields)
                let
                    source $ match (first fields)
                      (:some item)
                        match item
                          (String text) text
                          (List _nested) (raise |Expected-import-source-token)
                      (:none) (raise |Expected-import-source-token)
                    names $ match (last fields)
                      (:some item)
                        match item
                          (String alias)
                            [] $ str alias |/
                          (List referred)
                            filter
                              decode-map-as referred $ List String
                              fn (text)
                                fn-type $ Fn String $ -> Bool
                                not= text |[]
                      (:none) (raise |Expected-import-target-token)
                  [] source names
              (String _text) (raise |Expected-import-rule-list)
          :schema $ quote $ Fn app.schema/CirruSyntax
            -> $ Tuple String $ List String
        'namespace-locals $ %{} 'CodeEntry
          :code $ quote $ defn namespace-locals (files bookmark)
            match bookmark
              (:ns namespace _focus)
                match (get files namespace)
                  (:some file)
                    Some $ keys $ :defs file
                  (:none) None
              (:def _namespace _name _focus) None
          :schema $ quote $ Fn (Map String app.schema/FileEntry) app.bookmark/%bookmark
            -> $ Option $ Set String
        'peek-entry $ %{} 'CodeEntry
          :code $ quote $ defn peek-entry (files writer)
            match (get writer :peek-def)
              (:none) None
              (:some raw)
                match (app.schema/optional-legacy-value raw)
                  (:none) None
                  (:some _present)
                    let
                        fields $ decode-map-as raw $ Map app.schema/WireValue app.schema/WireValue
                      match (get fields :ns)
                        (:none) None
                        (:some raw-ns)
                          match (get fields :def)
                            (:none) None
                            (:some raw-def)
                              let
                                  namespace $ decode-map-as raw-ns 'String
                                  name $ decode-map-as raw-def 'String
                                match (get files namespace)
                                  (:none) None
                                  (:some file)
                                    get (:defs file) name
          :schema $ quote $ Fn (Map String app.schema/FileEntry) (Map app.schema/WireValue app.schema/WireValue)
            -> $ Option app.schema/CodeEntry
        'pick-from-ns $ %{} 'CodeEntry
          :code $ quote $ defn pick-from-ns (ns-info)
            let
                code $ app.schema/read-node $ :code (:ns ns-info)
                declarations $ match code
                  (app.schema/CirruExprShape expr) (app.schema/expr->syntax expr)
                  (app.schema/CirruLeafShape _leaf) (raise |Expected-namespace-expression)
                rules $ match (nth declarations 2)
                  (:none) ([])
                  (:some clause)
                    match clause
                      (List parts) (rest parts)
                      (String _text) (raise |Expected-namespace-require-clause)
                imported $ reduce rules ({})
                  fn (acc rule)
                    fn-type $ Fn
                      Map String $ List String
                      , app.schema/CirruSyntax $ ->
                        Map String $ List String
                    let[] (source names) (import-rule-entry rule) (assoc acc source names)
              {} (:imported imported)
                :defined $ keys $ :defs ns-info
          :schema $ quote $ Fn app.schema/FileEntry
            -> $ Map Tag NamespaceChoicesField
          :tests $ []
            %{} 'TestEntry (:name |typed-namespace-imports-and-wire-node)
              :code $ quote $ let
                  syntax $ [] |ns |demo.main $ [] |:require ([] |lib.core |:as |lib)
                    [] |util.core |:refer $ [] |[] |keep "|中文"
                  code $ app.schema/syntax->node syntax |author 1
                  entry $ app.schema/CodeEntry :doc |module :code code :examples ([]) :source-entry None
                  file $ app.schema/FileEntry :ns entry :defs
                    {} $ |main! entry
                    , :source-view None
                  info $ pick-from-ns file
                assert=
                  Some $ {}
                    |lib.core $ [] |lib/
                    |util.core $ [] |keep "|中文"
                  get info :imported
                assert=
                  Some $ #{} |main!
                  get info :defined
                let
                    raw-code $ .unwrap $ try-parse-cirru-edn-as (format-cirru-edn code) app.schema/WireValue
                    restored-file $ app.schema/FileEntry :ns
                      app.schema/CodeEntry :doc |module :code (app.schema/read-node raw-code) :examples ([]) :source-entry None
                      , :defs ({}) :source-view None
                  assert= (get info :imported)
                    get (pick-from-ns restored-file) :imported
                let
                    no-imports $ app.schema/syntax->node ([] |ns |empty.main) |author 1
                    empty-file $ app.schema/FileEntry :ns
                      app.schema/CodeEntry :doc | :code no-imports :examples ([]) :source-entry None
                      , :defs ({}) :source-view None
                  assert=
                    Some $ {}
                    get (pick-from-ns empty-file) :imported
              :tags $ #{} :unit
            %{} 'TestEntry (:name |duplicate-import-last-wins)
              :code $ quote $ let
                  syntax $ [] |ns |demo.main $ [] |:require ([] |lib.core |:as |first) ([] |lib.core |:as |second)
                  code $ app.schema/syntax->node syntax |author 1
                  entry $ app.schema/CodeEntry :doc | :code code :examples ([]) :source-entry None
                  file $ app.schema/FileEntry :ns entry :defs ({}) :source-view None
                assert=
                  Some $ {} $ |lib.core ([] |second/)
                  get (pick-from-ns file) :imported
              :tags $ #{} :unit
        'twig-page-editor $ %{} 'CodeEntry
          :code $ quote $ defn twig-page-editor (files old-files sessions users writer session-id usages-dict)
            match
              app.util/to-bookmark $ Some writer
              (:none)
                assoc
                  assoc
                    assoc
                      assoc
                        assoc
                          assoc
                            assoc
                              assoc
                                assoc (app.util/empty-wire-map) :focus $ []
                                , :others $ app.util/empty-wire-map
                              , :watchers $ app.util/empty-wire-map
                            , :expr None
                          , :peek-def None
                        , :preview-locals None
                      , :picker-choices $ app.util/empty-wire-map
                    , :changed :same
                  , :usages None
              (:some bookmark)
                let
                    namespace $ app.bookmark/get-namespace bookmark
                    choices $ if
                      match (get writer :picker-mode)
                        (:none) false
                        (:some value)
                          .some? $ app.schema/optional-legacy-value value
                      (get files namespace) .map $ fn (file)
                        fn-type $ Fn app.schema/FileEntry $ -> (Map app.schema/WireValue app.schema/WireValue)
                        pick-from-ns file
                      , None
                    usages $ match bookmark
                      (:def namespace name _focus)
                        get usages-dict $ app.schema/DependencyKey :reference namespace name
                      (:ns _namespace _focus) None
                  let
                      response $ assoc
                        assoc
                          assoc
                            assoc
                              assoc
                                assoc
                                  assoc
                                    assoc (app.util/empty-wire-map) :focus $ app.bookmark/get-focus bookmark
                                    , :others $ collaborators sessions users bookmark session-id
                                  , :watchers $ watchers sessions users session-id
                                , :expr $ bookmark-entry files bookmark
                              , :peek-def $ peek-entry files writer
                            , :preview-locals $ namespace-locals files bookmark
                          , :picker-choices $ .unwrap-or choices $ app.util/empty-wire-map
                        , :changed $ compare-entry (bookmark-entry files bookmark) (bookmark-entry old-files bookmark)
                    match usages
                      (:none) (assoc response :usages None)
                      (:some value) (assoc response :usages value)
          :schema $ quote $ Fn (Map String app.schema/FileEntry) (Map String app.schema/FileEntry)
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map app.schema/WireValue app.schema/WireValue
            , String (Map app.schema/WireValue app.schema/WireValue)
              -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |typed-entry-and-collaboration-wire-roundtrip)
            :code $ quote $ let
                ns-entry $ app.schema/CodeEntry :doc |Namespace :examples ([]) :source-entry None :code $ app.schema/syntax->node
                  [] |ns |demo $ [] |:require
                  , |source 0
                def-entry $ app.schema/CodeEntry :doc |Definition :examples ([]) :source-entry None :code $ app.schema/syntax->node
                  [] |defn |run ([]) |true
                  , |source 0
                file $ app.schema/FileEntry :ns ns-entry :defs
                  {} $ |run def-entry
                  , :source-view None
                files $ {} $ |demo file
                old-files $ {} $ |demo
                  app.schema/read-file-entry $ .unwrap $ try-parse-cirru-edn-as (format-cirru-edn file) app.schema/WireValue
                bookmark $ app.bookmark/%bookmark :def |demo |run $ []
                writer $ {}
                  :stack $ [] bookmark
                  :pointer 0
                  :peek-def $ {} (:ns |demo) (:def |run)
                self $ {} (:id |me) (:user-id |user)
                  :router $ app.schema/RouterView :editor
                  :writer writer
                peer $ assoc self :id |peer
                idle $ assoc (assoc self :id |idle) :writer $ {}
                  :stack $ []
                  :pointer 0
                viewer $ assoc (assoc self :id |viewer) :router $ app.schema/RouterView :watching |me
                sessions $ {} (|me self) (|peer peer) (|idle idle) (|viewer viewer)
                users $ {} $ |user
                  {} (:id |user) (:nickname |Public) (:password |synthetic-private)
                usages $ {} $
                  app.schema/DependencyKey :reference |demo |run
                  #{} $ app.schema/DependencyKey :def |demo |run
                frame $ twig-page-editor files old-files sessions users writer |me usages
                recovered $ app.schema/read-optional-code-entry $ .unwrap
                  get
                    .unwrap $ try-parse-cirru-edn-as (format-cirru-edn frame) (Map app.schema/WireValue app.schema/WireValue)
                    , :expr
                watching $ app.twig.watching/twig-watching peer |me files users
                empty-frame $ twig-page-editor files files sessions users
                  {} $ :stack $ []
                  , |me $ {}
                ns-frame $ twig-page-editor files files sessions users
                  assoc writer :stack $ [] $ app.bookmark/%bookmark :ns |demo ([])
                  , |me $ {}
              assert= def-entry $ .unwrap recovered
              assert= :same $ .unwrap $ get frame :changed
              assert= (#{} |peer)
                keys $ decode-map-as
                  .unwrap $ get frame :others
                  Map String $ Map Tag app.schema/WireValue
              assert= (#{} |viewer)
                keys $ decode-map-as
                  .unwrap $ get frame :watchers
                  Map String $ Map Tag app.schema/WireValue
              assert= None $ get
                decode-map-as
                  .unwrap $ get watching :member
                  Map Tag app.schema/WireValue
                , :password
              assert= (Some def-entry)
                .unwrap $ get watching :expr
              assert= (Some def-entry)
                .unwrap $ get frame :peek-def
              assert= None $ .unwrap $ get empty-frame :expr
              assert= None $ .unwrap $ get frame :preview-locals
              assert=
                Some $ #{} |run
                app.comp.page-editor/read-preview-locals $ .unwrap $ get ns-frame :preview-locals
              assert= None $ app.comp.page-editor/read-preview-locals None
              assert=
                Some $ #{} |run
                app.comp.page-editor/read-preview-locals $ #{} |run
              assert= true $ .unwrap $ get watching :working?
            :tags $ #{} :unit
        'watchers $ %{} 'CodeEntry
          :code $ quote $ defn watchers (sessions users session-id)
            filter-map-kv sessions $ fn (sid session)
              fn-type $ Fn String (Map app.schema/WireValue app.schema/WireValue)
                -> $ MapEntryDecision String $ Map app.schema/WireValue app.schema/WireValue
              match
                decode-map-as
                  .unwrap-or (get session :router) (app.schema/RouterView :files)
                  , app.schema/RouterView
                (:watching target)
                  if (app.schema/string-equal-legacy? session-id target)
                    MapEntryDecision :keep sid $ app.twig.user/session-user users session
                    MapEntryDecision :drop
                _ $ MapEntryDecision :drop
          :schema $ quote $ Fn
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map String $ Map app.schema/WireValue app.schema/WireValue
            , String
              -> $ Map String $ Map app.schema/WireValue app.schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.page-editor $ :require
          app.util :refer $ same-buffer? tree->cirru
          app.twig.user :refer $ twig-user
          app.util.list :refer $ compare-entry
          app.bookmark :as bookmark
          app.schema :as app-schema
    'app.twig.page-files $ %{} 'FileEntry
      :defs $ {}
        'ChangedFileField $ %{} 'CodeEntry
          :code $ quote $ defunion ChangedFileField Tag (Map String Tag)
          :schema $ quote UnionDef
        'FileDictKey $ %{} 'CodeEntry
          :code $ quote $ defunion FileDictKey String Tag
          :schema $ quote UnionDef
        'FileDictValue $ %{} 'CodeEntry
          :code $ quote $ defunion FileDictValue String app.bookmark/%bookmark (Map Tag app.twig.page-files/ChangedFileField)
          :schema $ quote UnionDef
        'FilePageField $ %{} 'CodeEntry
          :code $ quote $ defunion FilePageField (Map app.twig.page-files/FileDictKey app.twig.page-files/FileDictValue) (Option app.schema/FileEntry)
          :schema $ quote UnionDef
        'keys-set $ %{} 'CodeEntry
          :code $ quote $ defn keys-set (x) (keys x)
          :schema $ quote $ Fn (Map String V)
            -> $ Set String
            :generics V
        'render-changed-files $ %{} 'CodeEntry
          :code $ quote $ defn render-changed-files (files saved-files)
            filter-map-kv (merge files saved-files)
              fn (namespace _file)
                fn-type $ Fn String app.schema/FileEntry $ ->
                  MapEntryDecision String $ Map Tag ChangedFileField
                let
                    file $ get files namespace
                    saved-file $ get saved-files namespace
                    ns-change $ compare-entry
                      file .map $ fn (v)
                        fn-type $ Fn app.schema/FileEntry $ -> app.schema/CodeEntry
                        :ns v
                      saved-file .map $ fn (v)
                        fn-type $ Fn app.schema/FileEntry $ -> app.schema/CodeEntry
                        :ns v
                    defs $ match file
                      (:some value) (:defs value)
                      (:none) ({})
                    saved-defs $ match saved-file
                      (:some value) (:defs value)
                      (:none) ({})
                    def-changes $ filter-map-kv (merge defs saved-defs)
                      fn (name _entry)
                        fn-type $ Fn String app.schema/CodeEntry $ -> (MapEntryDecision String Tag)
                        let
                            change $ compare-entry (get defs name) (get saved-defs name)
                          if
                            = (get defs name) (get saved-defs name)
                            MapEntryDecision :drop
                            MapEntryDecision :keep name change
                  if
                    and (= :same ns-change) (empty? def-changes)
                    MapEntryDecision :drop
                    MapEntryDecision :keep namespace $ {} (:ns ns-change) (:defs def-changes)
          :schema $ quote $ Fn (Map String app.schema/FileEntry) (Map String app.schema/FileEntry)
            -> $ Map String $ Map Tag ChangedFileField
          :tests $ [] $ %{} 'TestEntry
            :name |equal-recovered-definitions-do-not-appear-changed
            :code $ quote $ let
                entry $ app.schema/CodeEntry :doc |same :code
                  app.schema/syntax->node ([] |ns |demo.main) |fixture 12
                  , :examples ([]) :source-entry None
                copy $ app.schema/read-code-entry $ .unwrap
                  try-parse-cirru-edn-as (format-cirru-edn entry) app.schema/WireValue
                before $ app.schema/FileEntry :ns entry :defs
                  {} $ |fresh entry
                  , :source-view None
                after $ app.schema/FileEntry :ns entry :defs
                  {} $ |fresh copy
                  , :source-view None
              assert= ({})
                render-changed-files
                  {} $ |demo.main after
                  {} $ |demo.main before
            :tags $ #{} :unit
        'session-highlights $ %{} 'CodeEntry
          :code $ quote $ defn session-highlights (sessions sid)
            filter-map-kv sessions $ fn (session-id raw-session)
              fn-type $ Fn String app.schema/WireValue $ -> (MapEntryDecision String app.bookmark/%bookmark)
              if (= session-id sid) (MapEntryDecision :drop)
                let
                    session $ decode-map-as raw-session $ Map app.schema/WireValue app.schema/WireValue
                    writer $ decode-map-as
                      .unwrap-or (get session :writer) (app.util/empty-wire-map)
                      Map app.schema/WireValue app.schema/WireValue
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) (app.util/empty-wire-list)
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , 'Number
                  match (nth stack pointer)
                    (:some bookmark) (MapEntryDecision :keep session-id bookmark)
                    (:none) (MapEntryDecision :drop)
          :schema $ quote $ Fn (Map String app.schema/WireValue) String
            -> $ Map String app.bookmark/%bookmark
          :tests $ [] $ %{} 'TestEntry (:name |other-session-selected-bookmarks)
            :code $ quote $ let
                ns-bookmark $ app.bookmark/%bookmark :ns |demo.main $ [] |1
                def-bookmark $ app.bookmark/%bookmark :def |demo.main |render $ [] |2
                sessions $ {}
                  |self $ {} $ :writer
                    {} $ :stack $ [] ns-bookmark
                  |other $ {} $ :writer
                    {} (:pointer 1)
                      :stack $ [] ns-bookmark def-bookmark
                  |empty $ {} $ :writer
                    {} $ :stack $ []
                  |stale $ {} $ :writer
                    {} (:pointer 4)
                      :stack $ [] ns-bookmark
                  |missing $ {}
                wire $ decode-map-as
                  .unwrap $ try-parse-cirru-edn-as (format-cirru-edn sessions) app.schema/WireValue
                  Map String $ Map app.schema/WireValue app.schema/WireValue
              assert=
                {} $ |other def-bookmark
                session-highlights wire |self
            :tags $ #{} :unit
        'twig-page-files $ %{} 'CodeEntry
          :code $ quote $ defn twig-page-files (files selected-ns saved-files draft-ns sessions sid source-templates)
            {}
              :ns-dict $ &map:fold-kv files ({})
                fn (docs key value)
                  fn-type $ Fn (Map String String) String app.schema/FileEntry $ -> (Map String String)
                  assoc docs key $ :doc $ :ns value
              :defs-dict $ match selected-ns
                (:some ns-name)
                  match (get files ns-name)
                    (:some file-entry)
                      &map:fold-kv (:defs file-entry) ({})
                        fn (docs key value)
                          fn-type $ Fn (Map String String) String app.schema/CodeEntry $ -> (Map String String)
                          assoc docs key $ :doc value
                    (:none) ({})
                (:none) ({})
              :changed-files $ render-changed-files files saved-files
              :peeking-file $ match draft-ns
                (:some ns-name) (get files ns-name)
                (:none) None
              :highlights $ session-highlights sessions sid
              :source-templates source-templates
          :schema $ quote $ Fn (Map String app.schema/FileEntry) (Option String) (Map String app.schema/FileEntry) (Option String) (Map String app.schema/WireValue) String (Map Tag String)
            -> $ Map Tag FilePageField
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.page-files $ :require
          app.util.list :refer $ compare-entry
          app.schema :as app-schema
    'app.twig.page-members $ %{} 'FileEntry
      :defs $ {} $ 'twig-page-members
        %{} 'CodeEntry
          :code $ quote $ defn twig-page-members (sessions users)
            filter-map-kv sessions $ fn (session-id session)
              fn-type $ Fn String (Map app.schema/WireValue app.schema/WireValue)
                -> $ MapEntryDecision String $ Map app.schema/WireValue app.schema/WireValue
              MapEntryDecision :keep session-id $ twig-member session $ app.twig.user/lookup-session-user users session
          :schema $ quote $ Fn
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map String $ Map app.schema/WireValue app.schema/WireValue
            -> $ Map String $ Map app.schema/WireValue app.schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.page-members $ :require
          app.twig.member :refer $ twig-member
          app.util :as app-util
          app.schema :as app-schema
    'app.twig.search $ %{} 'FileEntry
      :defs $ {} $ 'twig-search
        %{} 'CodeEntry
          :code $ quote $ defn twig-search (files)
            mapcat (&map:to-list files)
              fn (entry)
                fn-type $ Fn (Tuple String app.schema/FileEntry)
                  -> $ List app.bookmark/%bookmark
                let[] (namespace file) entry $ concat
                  [] $ bookmark/%bookmark :ns namespace $ []
                  map
                    &set:to-list $ keys $ :defs file
                    fn (name)
                      fn-type $ Fn String $ -> app.bookmark/%bookmark
                      bookmark/%bookmark :def namespace name $ []
          :schema $ quote $ Fn (Map String app.schema/FileEntry)
            -> $ List app.bookmark/%bookmark
          :tests $ [] $ %{} 'TestEntry
            :name |source-file-entries-become-recoverable-wire-bookmarks
            :code $ quote $ let
                entry $ app.schema/CodeEntry :doc | :examples ([]) :source-entry None :code $ app.schema/syntax->node
                  [] |defn |run $ []
                  , |source 0
                file $ app.schema/FileEntry :source-view None :ns entry :defs $ {} (|run entry)
                wire $ .unwrap $ try-parse-cirru-edn-as
                  format-cirru-edn $ twig-search $ {} (|demo file)
                  , app.schema/WireValue
                recovered $ bookmark/read-bookmarks wire
              assert= 2 $ .len recovered
              assert= true $ includes? recovered $ bookmark/%bookmark :ns |demo ([])
              assert= true $ includes? recovered $ bookmark/%bookmark :def |demo |run ([])
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.search $ :require (app.bookmark :as bookmark) (app.util :as app-util) (app.schema :as app-schema)
    'app.twig.user $ %{} 'FileEntry
      :defs $ {}
        'lookup-session-user $ %{} 'CodeEntry
          :code $ quote $ defn lookup-session-user (users session)
            match
              app.schema/read-optional-text $ get session :user-id
              (:none) ({})
              (:some id)
                .unwrap-or (get users id) ({})
          :schema $ quote $ Fn
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map app.schema/WireValue app.schema/WireValue
            -> $ Map app.schema/WireValue app.schema/WireValue
        'session-user $ %{} 'CodeEntry
          :code $ quote $ defn session-user (users session)
            twig-user $ lookup-session-user users session
          :schema $ quote $ Fn
            Map String $ Map app.schema/WireValue app.schema/WireValue
            Map app.schema/WireValue app.schema/WireValue
            -> $ Map app.schema/WireValue app.schema/WireValue
        'twig-user $ %{} 'CodeEntry
          :code $ quote $ defn twig-user (user)
            -> user $ dissoc :password
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue)
            -> $ Map app.schema/WireValue app.schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.user $ :require (app.util :as app-util) (app.schema :as app-schema)
    'app.twig.watching $ %{} 'FileEntry
      :defs $ {} $ 'twig-watching
        %{} 'CodeEntry
          :code $ quote $ defn twig-watching (session my-sid files users)
            let
                bookmark $ to-bookmark $ get session :writer
                self? $ app.schema/string-equal-legacy? my-sid $ .unwrap-or (get session :id) |
                entry $ bookmark .and-then $ fn (value)
                  fn-type $ Fn app.bookmark/%bookmark $ -> (Option app.schema/CodeEntry)
                  app.twig.page-editor/bookmark-entry files value
              assoc
                assoc
                  assoc
                    assoc
                      assoc
                        assoc
                          assoc (app.util/empty-wire-map) :member $ app.twig.user/session-user users session
                          , :bookmark bookmark
                        , :router $ .unwrap-or (get session :router) (app.schema/RouterView :files)
                      , :self? self?
                    , :working? $ and (.some? bookmark) (not self?)
                  , :focus $ .unwrap-or
                    .map bookmark $ fn (value)
                      fn-type $ Fn app.bookmark/%bookmark $ -> (List String)
                      app.bookmark/get-focus value
                    []
                , :expr entry
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) String (Map String app.schema/FileEntry)
            Map String $ Map app.schema/WireValue app.schema/WireValue
            -> $ Map app.schema/WireValue app.schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.twig.watching $ :require
          app.util :refer $ to-bookmark
          app.twig.user :refer $ twig-user
          app.bookmark :refer $ Bookmark
          app.schema :as app-schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (db op sid op-id op-time)
            match op
              (:session/connect) (session/connect db sid op-id op-time)
              (:session/disconnect) (session/disconnect db sid op-id op-time)
              (:session/select-ns op-data) (session/select-ns db op-data sid op-id op-time)
              (:user/nickname op-data)
                user/nickname db (decode-map-as op-data 'String) sid op-id op-time
              (:user/log-in op-data)
                user/log-in db
                  decode-map-as op-data $ List String
                  , sid op-id op-time
              (:user/sign-up op-data)
                user/sign-up db
                  decode-map-as op-data $ List String
                  , sid op-id op-time
              (:user/log-out) (user/log-out db &unit sid op-id op-time)
              (:user/change-theme op-data)
                user/change-theme db (decode-map-as op-data 'Tag) sid op-id op-time
              (:router/change op-data)
                router/change db (router/read-route op-data) sid op-id op-time
              (:writer/edit op-data) (writer/edit db op-data sid op-id op-time)
              (:writer/edit-ns) (writer/edit-ns db sid op-id op-time)
              (:writer/select op-data) (writer/select db op-data sid op-id op-time)
              (:writer/point-to op-data) (writer/point-to db op-data sid op-id op-time)
              (:writer/focus op-data)
                writer/focus db
                  decode-map-as op-data $ List String
                  , sid op-id op-time
              (:writer/go-up) (writer/go-up db sid op-id op-time)
              (:writer/go-down op-data)
                writer/go-down db
                  decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                  , sid op-id op-time
              (:writer/go-left) (writer/go-left db sid op-id op-time)
              (:writer/go-right) (writer/go-right db sid op-id op-time)
              (:writer/remove-idx op-data)
                writer/remove-idx db (decode-map-as op-data Number) sid op-id op-time
              (:writer/paste op-data) (writer/paste db op-data sid op-id op-time)
              (:writer/save-files op-data)
                writer/save-files db
                  match op-data
                    (:some name)
                      Some $ decode-map-as name 'String
                    (:none) None
                    _ $ raise |Expected-optional-save-namespace
                  , sid op-id op-time
              (:writer/collapse op-data)
                writer/collapse db (decode-map-as op-data Number) sid op-id op-time
              (:writer/move-next) (writer/move-next db sid op-id op-time)
              (:writer/move-previous) (writer/move-previous db sid op-id op-time)
              (:writer/move-order op-data)
                writer/move-order db
                  decode-map-as op-data $ Map Tag Number
                  , sid op-id op-time
              (:writer/finish) (writer/finish db sid op-id op-time)
              (:writer/draft-ns op-data) (writer/draft-ns db op-data sid op-id op-time)
              (:writer/hide-peek op-data) (writer/hide-peek db op-data sid op-id op-time)
              (:writer/picker-mode) (writer/picker-mode db sid op-id op-time)
              (:writer/pick-node op-data) (writer/pick-node db op-data sid op-id op-time)
              (:writer/doc-set path docstring)
                writer/doc-set db (writer/read-edit-bookmark path) (decode-map-as docstring String) sid op-id op-time
              (:ir/add-ns op-data) (ir/add-ns db op-data sid op-id op-time)
              (:ir/add-def op-data) (ir/add-def db op-data sid op-id op-time)
              (:ir/remove-def op-data) (ir/remove-def db op-data sid op-id op-time)
              (:ir/remove-ns op-data) (ir/remove-ns db op-data sid op-id op-time)
              (:ir/prepend-leaf op-data) (ir/prepend-leaf db op-data sid op-id op-time)
              (:ir/append-leaf op-data) (ir/append-leaf db op-data sid op-id op-time)
              (:ir/delete-node op-data) (ir/delete-node db op-data sid op-id op-time)
              (:ir/leaf-after op-data) (ir/leaf-after db op-data sid op-id op-time)
              (:ir/leaf-before op-data) (ir/leaf-before db op-data sid op-id op-time)
              (:ir/swap-left) (ir/swap-left db sid op-id op-time)
              (:ir/expr-before op-data) (ir/expr-before db op-data sid op-id op-time)
              (:ir/expr-after op-data) (ir/expr-after db op-data sid op-id op-time)
              (:ir/expr-replace op-data) (ir/expr-replace db op-data sid op-id op-time)
              (:ir/indent) (ir/indent db sid op-id op-time)
              (:ir/unindent) (ir/unindent db sid op-id op-time)
              (:ir/unindent-leaf) (ir/unindent-leaf db sid op-id op-time)
              (:ir/update-leaf op-data) (ir/update-leaf db op-data sid op-id op-time)
              (:ir/duplicate op-data) (ir/duplicate db op-data sid op-id op-time)
              (:ir/rename op-data) (ir/rename db op-data sid op-id op-time)
              (:ir/cp-ns op-data) (ir/transfer-namespace db op-data false)
              (:ir/mv-ns op-data) (ir/transfer-namespace db op-data true)
              (:ir/delete-entry op-data) (ir/delete-entry db op-data sid op-id op-time)
              (:ir/reset-files) (ir/reset-files db sid op-id op-time)
              (:ir/reset-at op-data) (ir/reset-at db op-data sid op-id op-time)
              (:ir/reset-ns op-data) (ir/reset-ns db op-data sid op-id op-time)
              (:ir/draft-expr op-data) (ir/draft-expr db op-data sid op-id op-time)
              (:ir/replace-file op-data)
                ir/replace-file db (decode-map-as op-data 'String) sid op-id op-time
              (:ir/file-config op-data) (ir/file-config db op-data sid op-id op-time)
              (:ir/clone-ns op-data) (ir/clone-ns db op-data sid op-id op-time)
              (:ir/toggle-comment) (ir/toggle-comment db sid op-id op-time)
              (:ir/fold-to-end) (ir/fold-to-end db sid op-id op-time)
              (:notify/push-message op-data)
                let
                    items $ decode-map-as op-data $ List app.schema/WireValue
                    kind $ match (.get items 0)
                      (:some v) (decode-map-as v Tag)
                      (:none) (raise "|Missing notification kind")
                    text $ match (.get items 1)
                      (:some v) (decode-map-as v String)
                      (:none) (raise "|Missing notification text")
                  notify/push-message db kind text sid op-id op-time
              (:notify/clear op-data) (notify/clear db op-data sid op-id op-time)
              (:notify/broadcast op-data) (notify/broadcast db op-data sid op-id op-time)
              (:analyze/goto-def op-data) (analyze/goto-def db op-data sid op-id op-time)
              (:analyze/abstract-def op-data) (analyze/abstract-def db op-data sid op-id op-time)
              (:analyze/peek-def op-data)
                analyze/peek-def db (decode-map-as op-data String) sid op-id op-time
              (:analyze/refresh-usages-dict) (analyze/refresh-usages-dict db sid op-id op-time)
              (:analyze/use-import-def target) (analyze/use-import-def db target sid op-id op-time)
              (:ping) db
              (:configs/update op-data)
                configs/update-configs db
                  decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                  , sid op-id op-time
              (:configs/update-entries op-data)
                configs/update-entries db (configs/read-entry-update op-data) sid op-id op-time
              _ $ do (eprintln "|Unknown op:" op) db
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) app.schema/DispatchOp String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
            :features :io :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require (app.updater.session :as session) (app.updater.user :as user) (app.updater.router :as router) (app.updater.ir :as ir) (app.updater.writer :as writer) (app.updater.notify :as notify) (app.updater.analyze :as analyze) (app.updater.watcher :as watcher) (app.updater.configs :as configs) (app.util :as app-util) (app.schema :as app-schema)
    'app.updater.analyze $ %{} 'FileEntry
      :defs $ {}
        'DependencyGraph $ %{} 'CodeEntry
          :code $ quote $ defstruct DependencyGraph
            :dependencies $ Map app.schema/DependencyKey $ Set app.schema/DependencyKey
            :usages $ Map app.schema/DependencyKey $ Set app.schema/DependencyKey
          :schema $ quote StructDef
        'DependencyImport $ %{} 'CodeEntry
          :code $ quote $ def DependencyImport
            defenum DependencyImport (:by-as String String)
              :by-refer String $ Set String
          :schema $ quote EnumDef
        'abstract-def $ %{} 'CodeEntry
          :code $ quote $ defn abstract-def (db op-data sid op-id op-time)
            let
                bookmark $ match
                  to-bookmark $ to-writer db sid
                  (:some b) b
                  (:none)
                    raise "|Select a definition before abstracting an expression"
                name $ decode-map-as op-data String
              match bookmark
                (:ns _namespace _focus)
                  raise "|Select a definition before abstracting an expression"
                (:def namespace _definition _focus)
                  let
                      file $ app.updater.writer/read-bookmark-file db bookmark
                      target $ app.bookmark/%bookmark :def namespace name $ []
                      exists? $ contains? (:defs file) name
                      next $ if exists?
                        decode-map-as
                          app.util/path-update-3 db :sessions sid :notifications $ push-warning op-id op-time $ str name "| already defined!"
                          Map app.schema/WireValue app.schema/WireValue
                        let
                            author $ decode-map-as
                              .unwrap-or (app.util/path-get-3 db :sessions sid :user-id) |
                              , String
                            selected $ app.updater.writer/read-bookmark-node db bookmark
                            code $ cirru->tree
                              [] |def name $ tree->cirru selected
                              , author op-time
                            entry $ schema/CodeEntry :doc | :code code :examples ([]) :source-entry None
                            with-definition $ app.updater.writer/write-bookmark-entry db target entry
                          app.updater.writer/write-bookmark-node with-definition bookmark $ cirru->tree name author op-time
                    decode-map-as
                      app.util/path-update-3 next :sessions sid :writer $ push-bookmark target false
                      Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'dependency-key->wire $ %{} 'CodeEntry
          :doc "|Keep the legacy keys in dependency maps sent to the client."
          :code $ quote $ defn dependency-key->wire (key) key
          :schema $ quote $ Fn schema/DependencyKey (-> schema/DependencyKey)
        'goto-def $ %{} 'CodeEntry
          :code $ quote $ defn goto-def (db op-data sid op-id op-time)
            let
                data $ decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                text $ decode-map-as
                  .unwrap-or (get data :text) |
                  , String
                reference $ parse-def text
                pkg $ decode-map-as
                  .unwrap-or (get db :package) |
                  , String
                warn $ fn (message)
                  fn-type $ Fn String $ -> (Map schema/WireValue schema/WireValue)
                  decode-map-as
                    app.util/path-update-3 db :sessions sid :notifications $ push-warning op-id op-time message
                    Map app.schema/WireValue app.schema/WireValue
              match (resolve-definition db sid reference)
                (:none)
                  warn $ str "|Cannot locate: " text
                (:some bookmark)
                  match bookmark
                    (:ns _namespace _focus)
                      warn $ str "|handling ns: " bookmark
                    (:def namespace name _focus)
                      if
                        or (= pkg namespace)
                          starts-with? namespace $ str pkg |.
                        let
                            files $ match (get db :files)
                              (:some v)
                                decode-map-as v $ Map String app.schema/FileEntry
                              (:none)
                                assert-type ({}) (Map String schema/FileEntry)
                            target-file $ get files namespace
                            exists? $ match target-file
                              (:some file)
                                contains? (:defs file) name
                              (:none) false
                          if exists?
                            decode-map-as
                              app.util/path-update-3 db :sessions sid :writer $ push-bookmark bookmark true
                              Map app.schema/WireValue app.schema/WireValue
                            if
                              match
                                try-decode-map-as
                                  .unwrap-or (get data :forced?) false
                                  , Bool
                                (:ok flag) flag
                                (:err _) false
                              let
                                  args $ .unwrap-or (get data :args) (app.util/empty-wire-list)
                                  form $ let
                                      name-syn $ assert-type (str name) schema/CirruSyntax
                                    match
                                      try-decode-map-as args $ List schema/CirruSyntax
                                      (:ok arg-syntax)
                                        [] (assert-type |defn schema/CirruSyntax) name-syn $ assert-type arg-syntax schema/CirruSyntax
                                      (:err _error)
                                        [] (assert-type |def schema/CirruSyntax) name-syn $ assert-type
                                          assert-type ([]) (List schema/CirruSyntax)
                                          , schema/CirruSyntax
                                  author $ decode-map-as
                                    .unwrap-or (app.util/path-get-3 db :sessions sid :user-id) |
                                    , String
                                  entry $ schema/CodeEntry :doc | :code (cirru->tree form author op-time) :examples ([]) :source-entry None
                                  file $ match target-file
                                    (:some file)
                                      assoc file :defs $ assoc (:defs file) name entry
                                    (:none)
                                      schema/FileEntry :ns
                                        schema/CodeEntry :doc | :code
                                          cirru->tree ([] |ns namespace) author op-time
                                          , :examples ([]) :source-entry None
                                        , :defs
                                          {} $ name entry
                                          , :source-view None
                                  next-db $ assoc db :files $ assoc files namespace file
                                decode-map-as
                                  app.util/path-update-3 next-db :sessions sid :writer $ push-bookmark bookmark false
                                  Map app.schema/WireValue app.schema/WireValue
                              warn $ str "|Does not exist: " bookmark
                        warn $ str "|From external ns: " bookmark
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'parse-all-deps $ %{} 'CodeEntry
          :doc "|main implementation of reading files and build a usages dictionary. Slow at current, need optimizations with mutable data.\n"
          :code $ quote $ defn parse-all-deps (files)
            let
                *usages $ ref $ assert-type ({})
                  Map schema/DependencyKey $ Set schema/DependencyKey
                *deps $ ref $ assert-type ({})
                  Map schema/DependencyKey $ Set schema/DependencyKey
              each (&map:to-list files)
                fn (pair)
                  fn-type $ Fn (Tuple String schema/FileEntry) (-> Unit)
                  let[] (namespace file) pair $ let
                      defs $ :defs file
                      local-defs $ keys defs
                      ns-expr $ tree->cirru $ schema/read-node
                        :code $ :ns file
                      import-rules $ parse-ns-rules ns-expr
                    each (&map:to-list defs)
                      fn (pair)
                        fn-type $ Fn (Tuple String schema/CodeEntry) (-> Unit)
                        let[] (definition entry) pair $ let
                            key $ schema/DependencyKey :def namespace definition
                            *entry-deps $ ref $ assert-type (#{}) (Set schema/DependencyKey)
                            collect! $ fn (reference)
                              fn-type $ Fn schema/DependencyKey $ -> Unit
                              let
                                  entries $ .unwrap-or (get @*usages reference) (#{})
                                swap! *usages assoc reference $ include entries key
                              swap! *entry-deps include reference
                              , &unit
                          parse-bookmarks-collect!
                            tree->cirru $ schema/read-node $ :code entry
                            , local-defs import-rules namespace definition collect!
                          swap! *deps assoc key @*entry-deps
                          , &unit
              DependencyGraph :dependencies @*deps :usages @*usages
          :schema $ quote $ Fn (Map String schema/FileEntry) (-> DependencyGraph)
        'parse-bookmarks-collect! $ %{} 'CodeEntry
          :code $ quote $ defn parse-bookmarks-collect! (tree local-defs import-rules this-ns this-def collect!)
            match tree
              (List children)
                each children $ fn (child)
                  fn-type $ Fn schema/CirruSyntax $ -> Unit
                  parse-bookmarks-collect! child local-defs import-rules this-ns this-def collect!
              (String leaf)
                let
                    sym $ if (starts-with? leaf |@)
                      &str:slice leaf 1 $ .len leaf
                      , leaf
                  if (contains? local-defs sym)
                    when (not= this-def sym)
                      collect! $ schema/DependencyKey :reference this-ns sym
                    each import-rules $ fn (rule)
                      fn-type $ Fn DependencyImport $ -> Unit
                      match rule
                        (:by-as namespace alias)
                          let
                              prefix $ str alias |/
                            when (starts-with? sym prefix)
                              collect! $ schema/DependencyKey :reference namespace $ &str:slice sym (.len prefix) (.len sym)
                        (:by-refer namespace definitions)
                          when (contains? definitions sym)
                            collect! $ schema/DependencyKey :reference namespace sym
                      , &unit
            , &unit
          :schema $ quote $ Fn schema/CirruSyntax (Set String) (List DependencyImport) String String
            Fn schema/DependencyKey $ -> Unit
            -> Unit
        'parse-ns-rules $ %{} 'CodeEntry
          :code $ quote $ defn parse-ns-rules (form)
            match form
              (String _leaf) ([])
              (List members)
                match (nth members 2)
                  (:none) ([])
                  (:some section)
                    match section
                      (String _leaf) ([])
                      (List rules)
                        mapcat (rest rules)
                          fn (rule)
                            fn-type $ Fn schema/CirruSyntax $ -> (List DependencyImport)
                            match rule
                              (String _leaf) ([])
                              (List pieces)
                                match (nth pieces 1)
                                  (:none) ([])
                                  (:some value)
                                    match value
                                      (List _nested) ([])
                                      (String method)
                                        match method
                                          |:as $ match (nth pieces 0)
                                            (:none) ([])
                                            (:some raw-ns)
                                              match (nth pieces 2)
                                                (:none) ([])
                                                (:some raw-alias)
                                                  [] $ DependencyImport :by-as (decode-map-as raw-ns String) (decode-map-as raw-alias String)
                                          |:refer $ match (nth pieces 0)
                                            (:none) ([])
                                            (:some raw-ns)
                                              match (nth pieces 2)
                                                (:none) ([])
                                                (:some raw-names)
                                                  [] $ DependencyImport :by-refer (decode-map-as raw-ns String)
                                                    &list:to-set $ decode-map-as raw-names $ List String
                                          _ $ []
          :schema $ quote $ Fn schema/CirruSyntax
            -> $ List DependencyImport
        'peek-def $ %{} 'CodeEntry
          :code $ quote $ defn peek-def (db text sid op-id op-time)
            let
                reference $ parse-def text
                pkg $ decode-map-as
                  .unwrap-or (get db :package) |
                  , String
                warn $ fn (message)
                  fn-type $ Fn String $ -> (Map schema/WireValue schema/WireValue)
                  decode-map-as
                    app.util/path-update-3 db :sessions sid :notifications $ push-warning op-id op-time message
                    Map app.schema/WireValue app.schema/WireValue
              match (resolve-definition db sid reference)
                (:none)
                  warn $ str "|Cannot locate: " text
                (:some bookmark)
                  match bookmark
                    (:ns _namespace _focus)
                      warn $ str "|Unexpected bookmark: " bookmark
                    (:def namespace name _focus)
                      if
                        starts-with? namespace $ str pkg |.
                        let
                            files $ match (get db :files)
                              (:some v)
                                decode-map-as v $ Map String app.schema/FileEntry
                              (:none)
                                assert-type ({}) (Map String schema/FileEntry)
                            exists? $ match (get files namespace)
                              (:some file)
                                contains? (:defs file) name
                              (:none) false
                          if exists?
                            decode-map-as
                              app.util/path-assoc-4 db :sessions sid :writer :peek-def $ {} (:ns namespace) (:def name)
                              Map app.schema/WireValue app.schema/WireValue
                            warn $ str "|Does not exist: " namespace "| " name
                        warn $ str "|External dep: " namespace
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'refresh-usages-dict $ %{} 'CodeEntry
          :code $ quote $ defn refresh-usages-dict (db sid op-id op-time)
            let
                graph $ parse-all-deps $ match (get db :files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none)
                    assert-type ({}) (Map String schema/FileEntry)
              -> db
                assoc :usages-dict $ wire-dependency-map $ :usages graph
                assoc :deps-dict $ wire-dependency-map $ :dependencies graph
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
          :tests $ [] $ %{} 'TestEntry (:name |typed-graph-preserves-anonymous-wire-keys)
            :code $ quote $ let
                make-entry $ fn (form)
                  fn-type $ Fn schema/CirruSyntax $ -> schema/CodeEntry
                  schema/CodeEntry :doc | :code (cirru->tree form |fixture 1) :examples ([]) :source-entry None
                file $ schema/FileEntry :ns
                  make-entry $ [] |ns |demo.main
                  , :defs
                    {}
                      |first $ make-entry $ [] |def |first |1
                      |second $ make-entry $ [] |def |second |first
                    , :source-view None
                db $ refresh-usages-dict
                  assoc (app.util/empty-wire-map) :files $ {} $ |demo.main file
                  , |fixture |edit 1
                first-ref $ app.schema/DependencyKey :reference |demo.main |first
                first-def $ app.schema/DependencyKey :def |demo.main |first
                second-def $ app.schema/DependencyKey :def |demo.main |second
                deps-dict $ decode-map-as
                  .unwrap $ get db :deps-dict
                  Map schema/DependencyKey $ Set schema/DependencyKey
                usages-dict $ decode-map-as
                  .unwrap $ get db :usages-dict
                  Map schema/DependencyKey $ Set schema/DependencyKey
              assert=
                {}
                  first-def $ #{}
                  second-def $ #{} first-ref
                , deps-dict
              assert=
                {} $ first-ref $ #{} second-def
                , usages-dict
              assert=
                Some $ #{} $ schema/DependencyKey :reference |demo.main |first
                get deps-dict second-def
              assert=
                #{} $ schema/DependencyKey :def |demo.main |second
                schema/read-dependency-set $ .unwrap $ get usages-dict first-ref
            :tags $ #{} :unit
        'resolve-definition $ %{} 'CodeEntry
          :code $ quote $ defn resolve-definition (db sid reference)
            match
              to-bookmark $ to-writer db sid
              (:none) None
              (:some bookmark)
                let
                    namespace $ app.bookmark/get-namespace bookmark
                    source $ app.updater.writer/read-bookmark-node db $ app.bookmark/%bookmark :ns namespace ([])
                    imports $ parse-deps $ tree->cirru source
                    key $ match reference
                      (:qualified alias _name) alias
                      (:unqualified name) name
                    method $ match reference
                      (:qualified _alias _name) :as
                      (:unqualified _name) :refer
                    name $ match reference
                      (:qualified _alias name) name
                      (:unqualified name) name
                  match (get imports key)
                    (:none)
                      Some $ app.bookmark/%bookmark :def namespace name $ []
                    (:some rule)
                      match rule
                        (:as target)
                          if (= method :as)
                            Some $ app.bookmark/%bookmark :def target name $ []
                            , None
                        (:refer target)
                          if (= method :refer)
                            Some $ app.bookmark/%bookmark :def target name $ []
                            , None
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String app.util/SymbolReference
            -> $ Option app.bookmark/%bookmark
            :features :io
            :open :decode
        'use-import-def $ %{} 'CodeEntry
          :code $ quote $ defn use-import-def (db picked sid op-id op-time)
            match
              to-bookmark $ to-writer db sid
              (:none)
                do (eprintln "|no bookmark yet") db
              (:some bookmark)
                match bookmark
                  (:ns _namespace _focus)
                    do (eprintln "|def import not working in ns rules") db
                  (:def current-ns _definition _focus)
                    let
                        author $ decode-map-as
                          app.util/get-required-path db $ [] :sessions sid :user-id
                          , String
                        target $ app.bookmark/read-bookmark picked
                        ns-bookmark $ app.bookmark/%bookmark :ns current-ns $ []
                        ns-tree $ schema/read-expr $ app.updater.writer/read-bookmark-node db ns-bookmark
                        to-tree $ fn (syntax)
                          fn-type $ Fn schema/CirruSyntax $ -> schema/CirruNode
                          cirru->tree syntax author op-time
                        insert $ fn (state text)
                          fn-type $ Fn (Map schema/WireValue schema/WireValue) String $ -> (Map schema/WireValue schema/WireValue)
                          let
                              next $ app.updater.writer/write-bookmark-node state bookmark $ to-tree text
                            decode-map-as
                              app.util/path-assoc-3 next :sessions sid :router $ schema/RouterView :editor
                              Map app.schema/WireValue app.schema/WireValue
                      match target
                        (:def pick-ns pick-def _focus)
                          if (= current-ns pick-ns) (insert db pick-def)
                            match
                              schema/find-node-path ns-tree (to-tree pick-ns) ([]) (Some |:refer)
                              (:none)
                                do (eprintln "|Failed to find ns node for refer") db
                              (:some coordinate)
                                let
                                    path $ butlast coordinate
                                  match (schema/node-at-path ns-tree path)
                                    (:none)
                                      do (eprintln "|Failed to read ns rule node") db
                                    (:some raw-rule)
                                      let
                                          rule $ schema/read-expr raw-rule
                                          def-node $ to-tree pick-def
                                        match
                                          schema/find-node-path rule def-node ([]) None
                                          (:some _existing) (insert db pick-def)
                                          (:none)
                                            let
                                                next-rule $ schema/dispatch-node-commands rule $ [] (schema/NodeCommand :update-last) (schema/NodeCommand :append def-node)
                                                next-tree $ schema/assoc-node-path ns-tree path next-rule
                                                next $ app.updater.writer/write-bookmark-node db ns-bookmark next-tree
                                              insert next pick-def
                        (:ns pick-ns _focus)
                          if (= current-ns pick-ns)
                            do (println "|already in namespace" current-ns) db
                            match
                              schema/find-node-path ns-tree (to-tree pick-ns) ([]) (Some |:as)
                              (:some coordinate)
                                match
                                  schema/node-at-path ns-tree $ butlast coordinate
                                  (:none)
                                    do (eprintln "|Failed to read ns rule node") db
                                  (:some raw-rule)
                                    let
                                        rule $ schema/read-expr raw-rule
                                      match
                                        last $ schema/expr->syntax rule
                                        (:none)
                                          do (eprintln "|Failed to read ns alias") db
                                        (:some raw-alias)
                                          insert db $ str (decode-map-as raw-alias String) |/
                              (:none)
                                let
                                    alias $ .unwrap-or
                                      last $ split pick-ns |.
                                      , pick-ns
                                    rule $ to-tree $ [] pick-ns |:as alias
                                    next-tree $ match
                                      schema/find-node-path ns-tree (to-tree |:require) ([]) None
                                      (:some coordinate)
                                        let
                                            path $ butlast coordinate
                                          match (schema/node-at-path ns-tree path)
                                            (:none) ns-tree
                                            (:some raw-section)
                                              let
                                                  section $ schema/read-expr raw-section
                                                schema/assoc-node-path ns-tree path $ schema/dispatch-node-commands section $ [] (schema/NodeCommand :append rule)
                                      (:none)
                                        schema/dispatch-node-commands ns-tree $ [] $ schema/NodeCommand :append
                                          to-tree $ [] |:require $ [] pick-ns |:as alias
                                    next $ app.updater.writer/write-bookmark-node db ns-bookmark next-tree
                                  insert next $ str alias |/
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'wire-dependency-map $ %{} 'CodeEntry
          :code $ quote $ defn wire-dependency-map (relations)
            filter-map-kv relations $ fn (key linked)
              MapEntryDecision :keep (dependency-key->wire key) (.map linked dependency-key->wire)
          :schema $ quote $ Fn
            Map schema/DependencyKey $ Set schema/DependencyKey
            -> $ Map schema/WireValue $ Set schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.analyze $ :require
          app.util :refer $ bookmark->path to-writer to-bookmark parse-deps tree->cirru cirru->tree parse-def push-warning
          app.util.stack :refer $ push-bookmark
          app.schema :as schema
    'app.updater.configs $ %{} 'FileEntry
      :defs $ {}
        'EntryUpdate $ %{} 'CodeEntry
          :code $ quote $ defenum EntryUpdate
            :reset $ Map String $ Map app.schema/WireValue app.schema/WireValue
            :merge $ Map String $ Map app.schema/WireValue app.schema/WireValue
            :dissoc String
          :schema $ quote EnumDef
        'read-entry-update $ %{} 'CodeEntry
          :code $ quote $ defn read-entry-update (raw)
            let
                items $ decode-map-as raw $ List app.schema/WireValue
              when
                not= 2 $ .len items
                raise |Expected-two-entry-update-fields
              let[] (raw-operation payload) items $ let
                  operation $ decode-map-as raw-operation 'Tag
                match operation
                  :reset $ EntryUpdate :reset $ decode-map-as payload
                    Map String $ Map app.schema/WireValue app.schema/WireValue
                  :merge $ EntryUpdate :merge $ decode-map-as payload
                    Map String $ Map app.schema/WireValue app.schema/WireValue
                  :dissoc $ EntryUpdate :dissoc $ decode-map-as payload 'String
                  _ $ raise |Unknown-entry-update-operation
          :schema $ quote $ Fn Input (-> EntryUpdate) (:generics Input) (:open :decode)
        'update-configs $ %{} 'CodeEntry
          :code $ quote $ defn update-configs (db settings session-id op-id op-time)
            if (contains? settings :version)
              raise "|Project version is managed by deps.cirru; use caps version set and reload."
              assoc db :configs $ merge
                decode-map-as
                  .unwrap-or (get db :configs) (app.util/empty-wire-map)
                  Map app.schema/WireValue app.schema/WireValue
                , settings
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) (Map app.schema/WireValue app.schema/WireValue) String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
        'update-entries $ %{} 'CodeEntry
          :code $ quote $ defn update-entries (db operation session-id op-id op-time)
            let
                entries $ decode-map-as
                  .unwrap-or (get db :entries) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                next $ match operation
                  (:reset value) value
                  (:merge value) (merge entries value)
                  (:dissoc name) (dissoc entries name)
              assoc db :entries next
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) EntryUpdate String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
          :tests $ [] $ %{} 'TestEntry
            :name |entry-update-wire-and-manifest-version-ownership
            :code $ quote $ let
                db $ {}
                  :entries $ {}
                  :configs $ {} $ :version |1.0.0
                entry $ {} (:mode :native) (:init-fn |app.main/main!) (:reload-fn |app.main/reload!)
                  :modules $ []
                reset $ update-entries db
                  read-entry-update $ [] :reset $ {} (|test entry)
                  , |session |op 1
                merged $ update-entries reset
                  read-entry-update $ [] :merge $ {} (|other entry)
                  , |session |op2 2
                removed $ update-entries merged
                  read-entry-update $ [] :dissoc |test
                  , |session |op3 3
                rejected? $ try
                  do
                    update-configs db
                      {} $ :version |2.0.0
                      , |session |op4 4
                    , false
                  fn (_error) true
              assert=
                Some $ {} $ |test entry
                get reset :entries
              assert=
                Some $ {} $ |other entry
                get removed :entries
              assert= true rejected?
            :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.configs $ :require (app.util :as app-util) (app.schema :as app-schema)
    'app.updater.ir $ %{} 'FileEntry
      :defs $ {}
        'NamespaceTransfer $ %{} 'CodeEntry
          :code $ quote $ defstruct NamespaceTransfer (:from String) (:to String)
          :schema $ quote StructDef
        'SiblingEdit $ %{} 'CodeEntry
          :code $ quote $ def SiblingEdit
            defenum SiblingEdit (:leaf-before) (:leaf-after) (:expr-before) (:expr-after)
          :schema $ quote EnumDef
        'add-def $ %{} 'CodeEntry
          :code $ quote $ defn add-def (db op-data session-id op-id op-time)
            let
                items $ decode-map-as op-data $ List String
                namespace $ match (.get items 0)
                  (:some v) v
                  (:none) (raise "|Missing namespace in add-def")
                definition $ match (.get items 1)
                  (:some v) v
                  (:none) (raise "|Missing definition in add-def")
                author $ decode-map-as
                  .unwrap-or (app.util/path-get-3 db :sessions session-id :user-id) |
                  , String
                entry $ schema/CodeEntry :doc | :code
                  cirru->tree
                    [] |defn definition $ []
                    , author op-time
                  , :examples ([]) :source-entry None
              app.updater.writer/write-bookmark-entry db
                app.bookmark/%bookmark :def namespace definition $ []
                , entry
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'add-ns $ %{} 'CodeEntry
          :code $ quote $ defn add-ns (db op-data session-id op-id op-time)
            let
                namespace $ decode-map-as op-data String
                author $ decode-map-as
                  .unwrap-or (app.util/path-get-3 db :sessions session-id :user-id) |
                  , String
                entry $ schema/CodeEntry :doc | :code
                  cirru->tree ([] |ns namespace) author op-time
                  , :examples ([]) :source-entry None
                file $ schema/FileEntry :ns entry :defs ({}) :source-view None
              decode-map-as
                -> db (app.util/path-assoc-2 :files namespace file) (app.util/path-assoc-4 :sessions session-id :writer :selected-ns namespace)
                Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'append-leaf $ %{} 'CodeEntry
          :code $ quote $ defn append-leaf (db op-data session-id op-id op-time) (insert-empty-leaf db session-id op-id op-time true)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'call-replace-expr $ %{} 'CodeEntry
          :code $ quote $ defn call-replace-expr (node from to)
            match node
              (app.schema/CirruLeafShape leaf)
                cond
                    = (:text leaf) from
                    assoc leaf :text to
                  (= (:text leaf) (str |@ from))
                    assoc leaf :text $ str |@ to
                  true leaf
              (app.schema/CirruExprShape expr)
                assoc expr :data $ filter-map-kv (:data expr)
                  fn (key child)
                    fn-type $ Fn String schema/CirruNode $ -> (MapEntryDecision String schema/CirruNode)
                    match (call-replace-expr child from to)
                      (app.schema/CirruLeafShape leaf)
                        if
                          blank? $ :text leaf
                          MapEntryDecision :drop
                          MapEntryDecision :keep key leaf
                      (app.schema/CirruExprShape nested) (MapEntryDecision :keep key nested)
          :schema $ quote $ Fn schema/CirruNode String String (-> schema/CirruNode)
        'clone-ns $ %{} 'CodeEntry
          :code $ quote $ defn clone-ns (db op-data sid op-id op-time)
            match (to-writer db sid)
              (:none) db
              (:some writer)
                let
                    selected-ns $ .unwrap-or
                      app.schema/read-optional-text $ get writer :selected-ns
                      , |
                    files $ decode-map-as
                      .unwrap-or (get db :files) ({})
                      Map String app.schema/FileEntry
                    warn $ fn (text)
                      fn-type $ Fn String $ -> (Map schema/WireValue schema/WireValue)
                      decode-map-as
                        app.util/path-update-3 db :sessions sid :notifications $ push-warning op-id op-time text
                        Map app.schema/WireValue app.schema/WireValue
                  match (try-decode-map-as op-data String)
                    (:ok _text)
                      let
                          new-ns $ decode-map-as op-data String
                        cond
                            not $ .includes? new-ns |.
                            warn "|Not a valid string!"
                          (.contains-key? files new-ns)
                            warn $ str new-ns "| already existed!"
                          true $ match (get files selected-ns)
                            (:none) (warn "|No selected namespace!")
                            (:some file)
                              let
                                  ns-entry $ :ns file
                                  expr $ schema/read-expr $ :code ns-entry
                                  children $ :data expr
                                  key $ match (key-nth children 1)
                                    (:some k) k
                                    (:none) (raise "|Missing namespace name key")
                                  next-expr $ match (get children key)
                                    (:none) (raise "|Missing namespace name node")
                                    (:some node)
                                      match node
                                        (app.schema/CirruLeafShape leaf)
                                          do
                                            assert "|Old namespace does not match selected namespace" $ = selected-ns $ :text leaf
                                            assoc expr :data $ assoc children key $ assoc leaf :text new-ns
                                        (app.schema/CirruExprShape _child) (raise "|Expected namespace name leaf")
                                  next-file $ assoc file :ns $ assoc ns-entry :code next-expr
                                decode-map-as
                                  app.util/path-assoc-4
                                    assoc db :files $ assoc files new-ns next-file
                                    , :sessions sid :writer :selected-ns new-ns
                                  Map app.schema/WireValue app.schema/WireValue
                    (:err _error) (warn "|Not a valid string!")
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'delete-entry $ %{} 'CodeEntry
          :code $ quote $ defn delete-entry (db op-data session-id op-id op-time)
            let
                bookmark $ app.bookmark/read-bookmark op-data
                files $ decode-map-as
                  .unwrap-or (get db :files) ({})
                  Map String app.schema/FileEntry
                next-files $ match bookmark
                  (:ns namespace _focus) (dissoc files namespace)
                  (:def namespace definition _focus)
                    match (get files namespace)
                      (:none) files
                      (:some file)
                        assoc files namespace $ assoc file :defs $ dissoc (:defs file) definition
                writer $ .unwrap-or (to-writer db session-id) (app.util/empty-wire-map)
                pointer $ decode-map-as
                  .unwrap-or (get writer :pointer) 0
                  , Number
                stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) (app.util/empty-wire-list)
                next-writer $ assoc
                  assoc writer :stack $ dissoc-idx stack pointer
                  , :pointer $ dec pointer
              decode-map-as
                app.util/path-assoc-3 (assoc db :files next-files) :sessions session-id :writer next-writer
                Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'delete-node $ %{} 'CodeEntry
          :code $ quote $ defn delete-node (db _op-data session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                match (app.bookmark/get-parent bookmark)
                  (:none)
                    decode-map-as
                      app.util/path-update-3 db :sessions session-id :notifications $ push-warning op-id op-time "|cannot delete from root"
                      Map app.schema/WireValue app.schema/WireValue
                  (:some parent)
                    match
                      last $ app.bookmark/get-focus bookmark
                      (:none) db
                      (:some current)
                        let
                            expr $ app.updater.writer/read-bookmark-expr db parent
                            children $ :data expr
                            child-keys $ sort
                              .to-list $ keys children
                              , &compare
                          match (index-of child-keys current)
                            (:none) db
                            (:some idx)
                              let
                                  parent-focus $ app.bookmark/get-focus parent
                                  next-focus $ if (= 0 idx) parent-focus $ match
                                    get child-keys $ dec idx
                                    (:some k) (conj parent-focus k)
                                    (:none) parent-focus
                                  next $ app.updater.writer/write-bookmark-node db parent $ assoc expr :data (dissoc children current)
                                app.updater.writer/focus next next-focus session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'draft-expr $ %{} 'CodeEntry
          :code $ quote $ defn draft-expr (db op-data session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                  app.updater.writer/write-bookmark-node db bookmark $ cirru->tree op-data author op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'duplicate $ %{} 'CodeEntry
          :code $ quote $ defn duplicate (db _op-data session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                match (app.bookmark/get-parent bookmark)
                  (:none) db
                  (:some parent)
                    match
                      last $ app.bookmark/get-focus bookmark
                      (:none) db
                      (:some current)
                        let
                            expr $ app.updater.writer/read-bookmark-expr db parent
                            children $ :data expr
                          match (get children current)
                            (:none) db
                            (:some child)
                              let
                                  key $ key-after children current
                                  next $ app.updater.writer/write-bookmark-node db parent $ assoc expr :data (assoc children key child)
                                app.updater.writer/focus next
                                  conj (app.bookmark/get-focus parent) key
                                  , session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'expr-after $ %{} 'CodeEntry
          :code $ quote $ defn expr-after (db _op-data session-id op-id op-time)
            insert-sibling db session-id op-id op-time $ SiblingEdit :expr-after
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'expr-before $ %{} 'CodeEntry
          :code $ quote $ defn expr-before (db _op-data session-id op-id op-time)
            insert-sibling db session-id op-id op-time $ SiblingEdit :expr-before
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'expr-replace $ %{} 'CodeEntry
          :code $ quote $ defn expr-replace (db op-data session-id op-id op-time)
            let
                fields $ decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                from $ match (get fields :from)
                  (:some v) (decode-map-as v String)
                  (:none) (raise "|Missing :from in expr-replace")
                to $ match (get fields :to)
                  (:some v) (decode-map-as v String)
                  (:none) (raise "|Missing :to in expr-replace")
                bookmark $ match (get fields :bookmark)
                  (:some v) (app.bookmark/read-bookmark v)
                  (:none) (raise "|Missing :bookmark in expr-replace")
                node $ app.updater.writer/read-bookmark-node db bookmark
              app.updater.writer/write-bookmark-node db bookmark $ call-replace-expr node from to
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'file-config $ %{} 'CodeEntry
          :code $ quote $ defn file-config (db op-data sid op-id op-time)
            match (app.util/path-get-4 db :sessions sid :writer :selected-ns)
              (:ok value)
                match (app.schema/optional-legacy-value value)
                  (:none) db
                  (:some _present)
                    let
                        namespace $ decode-map-as value String
                      decode-map-as
                        app.util/update-in-existing db ([] :files namespace :configs)
                          fn (configs)
                            merge
                              decode-map-as configs $ Map app.schema/WireValue app.schema/WireValue
                              decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                        Map app.schema/WireValue app.schema/WireValue
              (:err error)
                if (empty? error) db $ raise error
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'fold-to-end $ %{} 'CodeEntry
          :code $ quote $ defn fold-to-end (db session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                  match (app.bookmark/get-parent bookmark)
                    (:none)
                      do (eprintln "|does not work on root element") db
                    (:some parent)
                      match
                        last $ app.bookmark/get-focus bookmark
                        (:none) db
                        (:some end-key)
                          let
                              expr $ app.updater.writer/read-bookmark-expr db parent
                              children $ :data expr
                              prior $ filter-map-kv children $ fn (k v)
                                fn-type $ Fn String schema/CirruNode $ -> (MapEntryDecision String schema/CirruNode)
                                if
                                  < (&str:compare k end-key) 0
                                  MapEntryDecision :keep k v
                                  MapEntryDecision :drop
                              boxed $ filter-map-kv children $ fn (k v)
                                fn-type $ Fn String schema/CirruNode $ -> (MapEntryDecision String schema/CirruNode)
                                if
                                  >= (&str:compare k end-key) 0
                                  MapEntryDecision :keep k v
                                  MapEntryDecision :drop
                              child $ schema/CirruExprShape :at op-time :by author :data boxed
                            app.updater.writer/write-bookmark-node db parent $ assoc expr :data $ assoc prior end-key child
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'indent $ %{} 'CodeEntry
          :code $ quote $ defn indent (db session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    child $ app.updater.writer/read-bookmark-node db bookmark
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                    expr $ schema/CirruExprShape :at op-time :by author :data $ {} (bisection/mid-id child)
                    next $ app.updater.writer/write-bookmark-node db bookmark expr
                  app.updater.writer/focus next
                    conj (app.bookmark/get-focus bookmark) bisection/mid-id
                    , session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'insert-empty-leaf $ %{} 'CodeEntry
          :code $ quote $ defn insert-empty-leaf (db session-id op-id op-time at-end?)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    expr $ app.updater.writer/read-bookmark-expr db bookmark
                    children $ :data expr
                    key $ if at-end? (key-append children) (key-prepend children)
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                    leaf $ schema/CirruLeafShape :by author :at op-time :text |
                    updated $ app.updater.writer/write-bookmark-node db bookmark $ assoc expr :data (assoc children key leaf)
                  app.updater.writer/focus updated
                    conj (app.bookmark/get-focus bookmark) key
                    , session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number Bool
            -> $ Map schema/WireValue schema/WireValue
        'insert-sibling $ %{} 'CodeEntry
          :code $ quote $ defn insert-sibling (db session-id op-id op-time edit)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    focus $ app.bookmark/get-focus bookmark
                    parent $ .unwrap-or (app.bookmark/get-parent bookmark) bookmark
                    expr $ app.updater.writer/read-bookmark-expr db parent
                    children $ :data expr
                    key $ match (last focus)
                      (:none)
                        match edit
                          (:leaf-after) (key-append children)
                          _ $ raise "|Select a sibling before inserting"
                      (:some current)
                        match edit
                          (:leaf-before) (key-before children current)
                          (:expr-before) (key-before children current)
                          (:leaf-after) (key-after children current)
                          (:expr-after) (key-after children current)
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                    leaf $ schema/CirruLeafShape :at op-time :by author :text |
                    expression? $ match edit
                      (:expr-before) true
                      (:expr-after) true
                      _ false
                    child $ decode-map-as
                      if expression?
                        assert-type
                          schema/CirruExprShape :at op-time :by author :data $ {} $ bisection/mid-id leaf
                          , schema/CirruNode
                        assert-type leaf schema/CirruNode
                      , app.schema/CirruNode
                    changed $ app.updater.writer/write-bookmark-node db parent $ assoc expr :data (assoc children key child)
                    next-focus $ conj (app.bookmark/get-focus parent) key
                  app.updater.writer/focus changed
                    if expression? (conj next-focus bisection/mid-id) next-focus
                    , session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number SiblingEdit
            -> $ Map schema/WireValue schema/WireValue
        'leaf-after $ %{} 'CodeEntry
          :code $ quote $ defn leaf-after (db _op-data session-id op-id op-time)
            insert-sibling db session-id op-id op-time $ SiblingEdit :leaf-after
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'leaf-before $ %{} 'CodeEntry
          :code $ quote $ defn leaf-before (db _op-data session-id op-id op-time)
            insert-sibling db session-id op-id op-time $ SiblingEdit :leaf-before
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'prepend-leaf $ %{} 'CodeEntry
          :code $ quote $ defn prepend-leaf (db op-data session-id op-id op-time) (insert-empty-leaf db session-id op-id op-time false)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'remove-def $ %{} 'CodeEntry
          :code $ quote $ defn remove-def (db op-data session-id op-id op-time)
            match (app.util/path-get-4 db :sessions session-id :writer :selected-ns)
              (:err _e) db
              (:ok selected-ns)
                app.util/path-update-3 db :files selected-ns :defs $ fn (defs)
                  fn-type $ Fn (Option schema/WireValue)
                    -> $ Map String schema/WireValue
                    :open :decode
                  dissoc
                    decode-map-as
                      .unwrap-or defs $ app.util/empty-wire-map
                      Map String app.schema/WireValue
                    decode-map-as op-data String
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'remove-ns $ %{} 'CodeEntry
          :code $ quote $ defn remove-ns (db op-data session-id _op-id _op-time)
            let
                namespace $ decode-map-as op-data String
                files $ decode-map-as
                  .unwrap-or (get db :files) ({})
                  Map String app.schema/FileEntry
                next-db $ assoc db :files $ dissoc files namespace
              if
                = (app.util/path-get-4 db :sessions session-id :writer :selected-ns)
                  Result :ok $ assert-type namespace schema/WireValue
                app.util/path-assoc-4 next-db :sessions session-id :writer :selected-ns None
                , next-db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'rename $ %{} 'CodeEntry
          :code $ quote $ defn rename (db op-data session-id op-id op-time)
            let
                data $ decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                kind $ decode-map-as
                  .unwrap-or (get data :kind) :unknown
                  , Tag
              if
                and (not= kind :ns) (not= kind :def)
                do (println "|Unexpected kind:" kind) db
                let
                    namespace-fields $ match (get data :ns)
                      (:some v)
                        decode-map-as v $ Map Tag String
                      (:none) (raise "|Missing :ns in rename op")
                    old-ns $ match (get namespace-fields :from)
                      (:some v) v
                      (:none) (raise "|Missing :from in rename :ns")
                    new-ns $ match (get namespace-fields :to)
                      (:some v) v
                      (:none) (raise "|Missing :to in rename :ns")
                    files $ decode-map-as
                      .unwrap-or (get db :files) ({})
                      Map String app.schema/FileEntry
                    file $ match (get files old-ns)
                      (:some f) f
                      (:none)
                        raise $ str "|Missing source namespace: " old-ns
                  if (= kind :ns)
                    let
                        entry $ :ns file
                        expr $ schema/read-expr $ :code entry
                        children $ :data expr
                        key $ match (key-nth children 1)
                          (:some k) k
                          (:none) (raise "|Missing namespace name key")
                        child $ match (get children key)
                          (:none) (raise "|Missing namespace name node")
                          (:some node)
                            match node
                              (app.schema/CirruLeafShape leaf) (assoc leaf :text new-ns)
                              (app.schema/CirruExprShape _expr) (raise "|Expected namespace name leaf")
                        next-entry $ assoc entry :code $ assoc expr :data (assoc children key child)
                        next-files $ assoc (dissoc files old-ns) new-ns $ assoc file :ns next-entry
                      retarget-active-bookmark (assoc db :files next-files) session-id old-ns None new-ns |
                    if
                      not $ contains? files new-ns
                      decode-map-as
                        app.util/path-update-3 db :sessions session-id :notifications $ push-warning op-id op-time $ str "|no namespace: " new-ns
                        Map app.schema/WireValue app.schema/WireValue
                      let
                          fields $ match (get data :extra)
                            (:some v)
                              decode-map-as v $ Map Tag String
                            (:none) (raise "|Missing :extra in rename op")
                          old-name $ match (get fields :from)
                            (:some v) v
                            (:none) (raise "|Missing :from in rename :extra")
                          new-name $ match (get fields :to)
                            (:some v) v
                            (:none) (raise "|Missing :to in rename :extra")
                          defs $ :defs file
                          entry $ match (get defs old-name)
                            (:some e) e
                            (:none)
                              raise $ str "|Missing definition to rename: " old-name
                          expr $ schema/read-expr $ :code entry
                          children $ :data expr
                          annotated? $ match (val-nth children 1)
                            (:none) false
                            (:some node)
                              match node
                                (app.schema/CirruLeafShape leaf)
                                  starts-with? (:text leaf) |^
                                (app.schema/CirruExprShape _expr) false
                          key $ match
                            key-nth children $ if annotated? 2 1
                            (:some k) k
                            (:none) (raise "|Missing definition name key")
                          author $ decode-map-as
                            .unwrap-or (app.util/path-get-3 db :sessions session-id :user-id) |
                            , String
                          next-entry $ assoc entry :code $ assoc expr :data
                            assoc children key $ cirru->tree new-name author op-time
                          without-old $ assoc files old-ns $ assoc file :defs (dissoc defs old-name)
                          destination $ match (get without-old new-ns)
                            (:some d) d
                            (:none)
                              raise $ str "|Missing destination namespace: " new-ns
                          next-files $ assoc without-old new-ns $ assoc destination :defs
                            assoc (:defs destination) new-name next-entry
                        retarget-active-bookmark (assoc db :files next-files) session-id old-ns (Some old-name) new-ns new-name
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'replace-file $ %{} 'CodeEntry
          :code $ quote $ defn replace-file (db view sid op-id op-time)
            let
                author $ match (app.util/path-get-3 db :sessions sid :user-id)
                  (:ok value) (decode-map-as value 'String)
                  (:err _error) (raise |Missing-session-author)
              match (app.util/path-get-4 db :sessions sid :writer :draft-ns)
                (:ok raw-namespace)
                  match (app.schema/optional-legacy-value raw-namespace)
                    (:none) db
                    (:some _present)
                      let
                          namespace $ decode-map-as raw-namespace 'String
                          imported $ app.source/import-cli-file view author op-time
                        app.util/path-assoc-2 db :files namespace $ :file imported
                (:err _error) db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'reset-at $ %{} 'CodeEntry
          :code $ quote $ defn reset-at (db op-data session-id op-id op-time)
            let
                target $ app.updater.writer/read-edit-bookmark op-data
                namespace $ app.bookmark/get-namespace target
                files $ decode-map-as
                  .unwrap-or (get db :files) ({})
                  Map String app.schema/FileEntry
                saved $ decode-map-as
                  .unwrap-or (get db :saved-files) ({})
                  Map String app.schema/FileEntry
                current-file $ get files namespace
                saved-file $ get saved namespace
              match target
                (:ns _namespace _focus)
                  match saved-file
                    (:none)
                      assoc db :files $ dissoc files namespace
                    (:some previous)
                      let
                          file $ .unwrap-or current-file $ assoc previous :defs ({})
                        assoc db :files $ assoc files namespace $ assoc file :ns (:ns previous)
                (:def _namespace definition _focus)
                  match saved-file
                    (:some previous)
                      match
                        get (:defs previous) definition
                        (:some entry)
                          let
                              file $ .unwrap-or current-file $ assoc previous :defs ({})
                            assoc db :files $ assoc files namespace $ assoc file :defs
                              assoc (:defs file) definition entry
                        (:none)
                          match current-file
                            (:none) db
                            (:some file)
                              assoc db :files $ assoc files namespace $ assoc file :defs
                                dissoc (:defs file) definition
                    (:none)
                      match current-file
                        (:none) db
                        (:some file)
                          assoc db :files $ assoc files namespace $ assoc file :defs
                            dissoc (:defs file) definition
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'reset-files $ %{} 'CodeEntry
          :code $ quote $ defn reset-files (db session-id op-id op-time)
            assoc db :files $ .unwrap-or (get db :saved-files) (app.util/empty-wire-map)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'reset-ns $ %{} 'CodeEntry
          :code $ quote $ defn reset-ns (db op-data session-id op-id op-time)
            let
                namespace $ decode-map-as op-data String
                files $ decode-map-as
                  .unwrap-or (get db :files) ({})
                  Map String app.schema/FileEntry
                saved $ decode-map-as
                  .unwrap-or (get db :saved-files) ({})
                  Map String app.schema/FileEntry
              assoc db :files $ match (get saved namespace)
                (:some file) (assoc files namespace file)
                (:none) (dissoc files namespace)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'retarget-active-bookmark $ %{} 'CodeEntry
          :code $ quote $ defn retarget-active-bookmark (db sid old-ns old-def new-ns new-def)
            match (to-writer db sid)
              (:none) db
              (:some writer-map)
                let
                    target $ match
                      to-bookmark $ Some writer-map
                      (:none) None
                      (:some bookmark)
                        match bookmark
                          (:ns namespace focus)
                            if
                              and (= namespace old-ns) (.none? old-def)
                              Some $ %bookmark :ns new-ns focus
                              , None
                          (:def namespace definition focus)
                            if (not= namespace old-ns) None $ match old-def
                              (:none)
                                Some $ %bookmark :def new-ns definition focus
                              (:some old-name)
                                if (= definition old-name)
                                  Some $ %bookmark :def new-ns new-def focus
                                  , None
                  match target
                    (:none) db
                    (:some bookmark)
                      let
                          pointer $ decode-map-as
                            .unwrap-or (get writer-map :pointer) 0
                            , Number
                        decode-map-as (app.util/path-assoc-5 db :sessions sid :writer :stack pointer bookmark) (Map app.schema/WireValue app.schema/WireValue)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String (Option String) String String
            -> $ Map schema/WireValue schema/WireValue
        'swap-left $ %{} 'CodeEntry
          :doc "|say we have `a b`, focus at `b`, `:swap-left` moves `b` to left, gets `b a`, and focus at `a` now. internally, path to `a` is maintained."
          :code $ quote $ defn swap-left (db session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                match (app.bookmark/get-parent bookmark)
                  (:none) db
                  (:some parent)
                    match
                      last $ app.bookmark/get-focus bookmark
                      (:none) db
                      (:some current)
                        let
                            expr $ app.updater.writer/read-bookmark-expr db parent
                            children $ :data expr
                            child-keys $ sort
                              .to-list $ keys children
                              , &compare
                          match (index-of child-keys current)
                            (:none) db
                            (:some idx)
                              if (= idx 0) db $ match
                                get child-keys $ dec idx
                                (:none) db
                                (:some left)
                                  match (get children current)
                                    (:none) db
                                    (:some child)
                                      let
                                          next-data $ assoc-before (dissoc children current) left child
                                          next $ app.updater.writer/write-bookmark-node db parent $ assoc expr :data next-data
                                        app.updater.writer/focus next
                                          conj (app.bookmark/get-focus parent) left
                                          , session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'toggle-comment $ %{} 'CodeEntry
          :code $ quote $ defn toggle-comment (db sid op-id op-time)
            match
              to-bookmark $ to-writer db sid
              (:none) db
              (:some bookmark)
                match (app.updater.writer/read-bookmark-node db bookmark)
                  (app.schema/CirruExprShape expr)
                    let
                        data $ :data expr
                        first-key $ get-min-key data
                        comment-key $ match first-key
                          (:none) None
                          (:some key)
                            match (get data key)
                              (:none) None
                              (:some node)
                                match node
                                  (app.schema/CirruLeafShape leaf)
                                    if
                                      = |; $ :text leaf
                                      Some key
                                      , None
                                  (app.schema/CirruExprShape _child) None
                        next-data $ match comment-key
                          (:some key) (dissoc data key)
                          (:none)
                            let
                                author $ match (app.util/path-get-3 db :sessions sid :user-id)
                                  (:ok value)
                                    match (app.schema/optional-legacy-value value)
                                      (:none) |
                                      (:some _present) (decode-map-as value String)
                                  (:err error)
                                    if (empty? error) | $ raise error
                                marker $ cirru->tree |; author op-time
                              assoc-prepend data marker
                      app.updater.writer/write-bookmark-node db bookmark $ assoc expr :data next-data
                  (app.schema/CirruLeafShape leaf)
                    do (println "|Toggle comment at wrong place," leaf) db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'transfer-namespace $ %{} 'CodeEntry
          :doc "|Validate both names and the source entry before altering the file map."
          :code $ quote $ defn transfer-namespace (db op-data move?)
            let
                transfer $ decode-map-as op-data 'app.updater.ir/NamespaceTransfer
                files $ match (get db :files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none) (raise "|Missing :files in db")
                source $ match
                  get files $ :from transfer
                  (:some f) f
                  (:none)
                    raise $ str "|Missing source namespace: " $ :from transfer
                next $ if move?
                  dissoc files $ :from transfer
                  , files
              assoc db :files $ assoc next (:to transfer) source
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) T Bool
            -> $ Map schema/WireValue schema/WireValue
            :generics T
          :tests $ [] $ %{} 'TestEntry (:name |checked-namespace-transfer-and-selection)
            :code $ quote $ let
                entry $ app.schema/CodeEntry :doc | :code
                  app.util/cirru->tree ([] |ns |demo.source) |fixture 1
                  , :examples ([]) :source-entry None
                file $ app.schema/FileEntry :ns entry :defs ({}) :source-view None
                db $ -> (app.util/empty-wire-map)
                  assoc :files $ {} $ |demo.source file
                  app.util/path-assoc-4 :sessions |sid :writer :selected-ns |demo.source
                names $ {} (:from |demo.source) (:to |demo.copy)
                copied $ transfer-namespace db names false
                moved $ transfer-namespace db names true
              assert= (Result :ok file) (app.util/path-get-2 copied :files |demo.copy)
              assert= (Result :ok file) (app.util/path-get-2 copied :files |demo.source)
              assert= (Result :ok file) (app.util/path-get-2 moved :files |demo.copy)
              assert=
                Some $ {} $ |demo.copy file
                get moved :files
              assert= (Result :ok |demo.source)
                app.util/path-get-4 (remove-ns copied |demo.copy |sid |edit 1) :sessions |sid :writer :selected-ns
              assert= (Result :ok None)
                app.util/path-get-4 (remove-ns copied |demo.source |sid |edit 1) :sessions |sid :writer :selected-ns
            :tags $ #{} :unit
        'unindent $ %{} 'CodeEntry
          :code $ quote $ defn unindent (db session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    expr $ app.updater.writer/read-bookmark-expr db bookmark
                    children $ :data expr
                  match (app.bookmark/get-parent bookmark)
                    (:none)
                      if
                        = 1 $ .len children
                        match (get-min-key children)
                          (:none) db
                          (:some key)
                            match (get children key)
                              (:none) db
                              (:some child-node) (app.updater.writer/write-bookmark-node db bookmark child-node)
                        , db
                    (:some parent)
                      match
                        last $ app.bookmark/get-focus bookmark
                        (:none) db
                        (:some key)
                          let
                              base $ app.updater.writer/read-bookmark-expr db parent
                              base-data $ :data base
                              keys-in-order $ sort $ &set:to-list (keys base-data)
                              child-keys $ sort $ &set:to-list (keys children)
                            match (index-of keys-in-order key)
                              (:none) db
                              (:some index)
                                let
                                    limit $ .unwrap-or
                                      .get keys-in-order $ inc index
                                      , bisection/max-id
                                    next-data $ loop
                                        data base-data
                                        remaining child-keys
                                        next-key key
                                      match (first remaining)
                                        (:none) data
                                        (:some child-key)
                                          match (get children child-key)
                                            (:some child-node)
                                              recur (assoc data next-key child-node) (rest remaining) (bisection/bisect next-key limit)
                                            (:none)
                                              recur data (rest remaining) (bisection/bisect next-key limit)
                                  app.updater.writer/write-bookmark-node db parent $ assoc base :data next-data
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'unindent-leaf $ %{} 'CodeEntry
          :code $ quote $ defn unindent-leaf (db session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    parent $ .unwrap-or (app.bookmark/get-parent bookmark) bookmark
                    expr $ app.updater.writer/read-bookmark-expr db parent
                    children $ :data expr
                  if
                    = 1 $ .len children
                    match (get-min-key children)
                      (:none) db
                      (:some key)
                        match (get children key)
                          (:none) db
                          (:some child-node)
                            let
                                updated $ app.updater.writer/write-bookmark-node db parent child-node
                              app.updater.writer/focus updated (app.bookmark/get-focus parent) session-id op-id op-time
                    , db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'update-leaf $ %{} 'CodeEntry
          :code $ quote $ defn update-leaf (db op-data session-id op-id op-time)
            match
              to-bookmark $ to-writer db session-id
              (:none) db
              (:some bookmark)
                let
                    author $ decode-map-as
                      app.util/get-required-path db $ [] :sessions session-id :user-id
                      , String
                    fields $ decode-map-as op-data $ Map app.schema/WireValue app.schema/WireValue
                  match (app.updater.writer/read-bookmark-node db bookmark)
                    (app.schema/CirruLeafShape leaf)
                      match (get fields :at)
                        (:none)
                          do (println "|invalid updata op:" op-data) db
                        (:some raw-at)
                          match (get fields :text)
                            (:none)
                              do (println "|invalid updata op:" op-data) db
                            (:some raw-text)
                              let
                                  at $ decode-map-as raw-at Number
                                if
                                  > at $ :at leaf
                                  let
                                      text $ decode-map-as raw-text String
                                    app.updater.writer/write-bookmark-node db bookmark $ schema/CirruLeafShape :at at :by author :text text
                                  do (println "|invalid updata op:" op-data) db
                    (app.schema/CirruExprShape _expr) (raise "|Expected Cirru leaf node")
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.ir $ :require (app.schema :as schema) (bisection-key.core :as bisection)
          app.util.list :refer $ dissoc-idx
          bisection-key.util :refer $ key-before key-after key-prepend key-append assoc-prepend key-nth assoc-nth val-nth get-min-key assoc-before
          app.bookmark :refer $ Bookmark %bookmark
          app.util :refer $ expr? leaf? bookmark->path to-writer to-bookmark cirru->tree push-warning
    'app.updater.notify $ %{} 'FileEntry
      :defs $ {}
        'broadcast $ %{} 'CodeEntry
          :code $ quote $ defn broadcast (db op-data sid op-id op-time)
            let
                user-id $ decode-map-as
                  app.util/get-required-path db $ [] :sessions sid :user-id
                  , String
                user-name $ decode-map-as
                  app.util/get-required-path db $ [] :users user-id :name
                  , String
                message $ str user-name "|: " $ app.schema/wire->str op-data
                sessions $ match (get db :sessions)
                  (:some s)
                    decode-map-as s $ Map String $ Map app.schema/WireValue app.schema/WireValue
                  (:none)
                    assert-type ({})
                      Map String $ Map app.schema/WireValue app.schema/WireValue
                next-sessions $ filter-map-kv sessions $ fn (id session)
                  fn-type $ Fn String (Map app.schema/WireValue app.schema/WireValue)
                    -> $ MapEntryDecision String $ Map app.schema/WireValue app.schema/WireValue
                  MapEntryDecision :keep id $ assoc session :notifications $
                    push-info op-id op-time message
                    get session :notifications
              assoc db :sessions next-sessions
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) app.schema/WireValue String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
        'clear $ %{} 'CodeEntry
          :code $ quote $ defn clear (db op-data session-id op-id op-time)
            app.util/path-assoc-3 db :sessions session-id :notifications $ []
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) app.schema/WireValue String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
        'push-message $ %{} 'CodeEntry
          :code $ quote $ defn push-message (db kind text sid op-id op-time)
            decode-map-as
              app.util/path-update-3 db :sessions sid :notifications $ app.util/push-notification kind op-id op-time text
              Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) Tag String String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.notify $ :require
          app.util :refer $ push-info
          app.schema :as app-schema
    'app.updater.router $ %{} 'FileEntry
      :defs $ {}
        'Route $ %{} 'CodeEntry
          :code $ quote $ defenum Route (:files) (:graph) (:editor) (:profile) (:search) (:configs) (:watching String)
          :schema $ quote EnumDef
        'change $ %{} 'CodeEntry
          :code $ quote $ defn change (db route session-id _op-id _op-time)
            app.util/path-assoc-3 db :sessions session-id :router $ route->wire route
          :schema $ quote $ Fn (Map app.schema/WireValue app.schema/WireValue) Route String String Number
            -> $ Map app.schema/WireValue app.schema/WireValue
        'read-route $ %{} 'CodeEntry
          :code $ quote $ defn read-route (raw)
            match (try-decode-map-as raw Route)
              (:ok r) r
              (:err _e)
                match (decode-map-as raw app.schema/RouterView)
                  (:files) (Route :files)
                  (:graph) (Route :graph)
                  (:editor) (Route :editor)
                  (:profile) (Route :profile)
                  (:search) (Route :search)
                  (:configs) (Route :configs)
                  (:watching sid) (Route :watching sid)
                  _ $ raise |Unknown-editor-route
          :schema $ quote $ Fn Raw (-> Route) (:generics Raw)
        'route->wire $ %{} 'CodeEntry
          :doc "|Encode a typed route as the original anonymous WebSocket enum."
          :code $ quote $ defn route->wire (route)
            match route
              (:files) (app.schema/RouterView :files)
              (:graph) (app.schema/RouterView :graph)
              (:editor) (app.schema/RouterView :editor)
              (:profile) (app.schema/RouterView :profile)
              (:search) (app.schema/RouterView :search)
              (:configs) (app.schema/RouterView :configs)
              (:watching sid) (app.schema/RouterView :watching sid)
          :schema $ quote $ Fn Route (-> app.schema/RouterView)
          :tests $ [] $ %{} 'TestEntry
            :name |checked-local-routes-retain-anonymous-wire-protocol
            :code $ quote $ do
              assert= (app.schema/RouterView :files)
                route->wire $ read-route $ app.schema/RouterView :files
              assert= (app.schema/RouterView :watching |peer)
                route->wire $ read-route $ app.schema/RouterView :watching |peer
              assert=
                app.schema/DispatchOp :router/change $ app.schema/RouterView :watching |peer
                route-op $ Route :watching |peer
              assert= true $ try
                do
                  read-route $ app.schema/RouterView :unknown
                  , false
                fn (_error) true
            :tags $ #{} :unit
        'route-op $ %{} 'CodeEntry
          :doc "|Encode a typed navigation request using the existing WebSocket action format."
          :code $ quote $ defn route-op (route)
            app.schema/DispatchOp :router/change $ route->wire route
          :schema $ quote $ Fn Route (-> app.schema/DispatchOp)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.router $ :require (app.util :as app-util) (app.schema :as app-schema)
    'app.updater.session $ %{} 'FileEntry
      :defs $ {}
        'connect $ %{} 'CodeEntry
          :code $ quote $ defn connect (db session-id op-id op-time)
            app.util/path-assoc-2 db :sessions session-id $ merge schema/session $ {} (:id session-id)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'disconnect $ %{} 'CodeEntry
          :code $ quote $ defn disconnect (db session-id op-id op-time)
            update db :sessions $ fn (sessions)
              fn-type $ Fn schema/WireValue
                -> $ Map String schema/WireValue
                :open :decode
              dissoc
                decode-map-as sessions $ Map String app.schema/WireValue
                , session-id
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'select-ns $ %{} 'CodeEntry
          :code $ quote $ defn select-ns (db op-data session-id op-id op-time) (app.util/path-assoc-4 db :sessions session-id :writer :selected-ns op-data)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.session $ :require (app.schema :as schema) (app.util :as app-util)
    'app.updater.user $ %{} 'FileEntry
      :defs $ {}
        'change-theme $ %{} 'CodeEntry
          :code $ quote $ defn change-theme (db theme sid _op-id _op-time)
            -> db
              app.util/path-assoc-3 :users (session-user-id db sid) :theme theme
              app.util/path-assoc-3 :sessions sid :theme theme
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) Tag String String Number
            -> $ Map schema/WireValue schema/WireValue
        'log-in $ %{} 'CodeEntry
          :code $ quote $ defn log-in (db credentials session-id op-id op-time)
            let[] (username password) credentials $ let
                users $ decode-map-as
                  .unwrap-or (get db :users) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                sessions $ decode-map-as
                  .unwrap-or (get db :sessions) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                session $ .unwrap-or (get sessions session-id) (app.util/empty-wire-map)
                maybe-user $ find-first
                  fn (user)
                    fn-type $ Fn (Map schema/WireValue schema/WireValue) (-> Bool)
                    app.schema/string-equal-legacy? username $ .unwrap-or (get user :name) |
                  &set:to-list $ distinct-values users
                next $ match maybe-user
                  (:some user)
                    if
                      app.schema/string-equal-legacy? (md5 password)
                        .unwrap-or (get user :password) |
                      assoc session :user-id $ .unwrap-or (get user :id) |
                      assoc session :notifications $
                        push-warning op-id op-time $ str "|Wrong password for " username
                        get session :notifications
                  (:none)
                    assoc session :notifications $
                      push-warning op-id op-time $ str "|No user named: " username
                      get session :notifications
              assoc db :sessions $ assoc sessions session-id next
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (List String) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'log-out $ %{} 'CodeEntry
          :code $ quote $ defn log-out (db op-data session-id op-id op-time) (app.util/path-assoc-3 db :sessions session-id :user-id None)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) Unit String String Number
            -> $ Map schema/WireValue schema/WireValue
        'nickname $ %{} 'CodeEntry
          :code $ quote $ defn nickname (db nickname sid _op-id _op-time)
            app.util/path-assoc-3 db :users (session-user-id db sid) :nickname $ if (blank? nickname) |Someone nickname
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String String Number
            -> $ Map schema/WireValue schema/WireValue
        'session-user-id $ %{} 'CodeEntry
          :code $ quote $ defn session-user-id (db sid)
            match (app.util/path-get-3 db :sessions sid :user-id)
              (:ok value) (decode-map-as value 'String)
              (:err _error) (raise |Missing-session-user-id)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String (-> String)
        'sign-up $ %{} 'CodeEntry
          :code $ quote $ defn sign-up (db op-data session-id op-id op-time)
            let[] (username password) op-data $ let
                users $ decode-map-as
                  .unwrap-or (get db :users) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
              let
                  maybe-user $ find-first
                    fn (user)
                      fn-type $ Fn (Map schema/WireValue schema/WireValue) (-> Bool)
                      app.schema/string-equal-legacy? username $ .unwrap-or (get user :name) |
                    &set:to-list $ distinct-values users
                let
                    new-user-id $ str |u $ count users
                  if (.some? maybe-user)
                    app.util/path-update-3 db :sessions session-id :notifications $ push-warning op-id op-time $ str "|Name is taken: " username
                    -> db (app.util/path-assoc-3 :sessions session-id :user-id new-user-id)
                      app.util/path-assoc-2 :users new-user-id $ merge schema/user $ {} (:id new-user-id) (:name username) (:nickname username)
                        :password $ md5 password
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (List String) String String Number
            -> $ Map schema/WireValue schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.user $ :require
          app.util :refer $ find-first push-warning
          app.util.compile :refer $ md5
          app.schema :as schema
    'app.updater.watcher $ %{} 'FileEntry
      :defs $ {}
        'choose-source-version $ %{} 'CodeEntry
          :code $ quote $ defn choose-source-version (label previous current incoming)
            if (= current previous) incoming $ if
              or (= incoming previous) (= incoming current)
              , current $ raise
                str "|Source changed while editor has pending changes: " label
          :schema $ quote $ Fn String T T T (-> T) (:generics T)
            :where $ T Eq
          :tests $ [] $ %{} 'TestEntry
            :name |three-way-choice-retains-local-and-rejects-overlap
            :code $ quote $ do
              assert= |remote $ choose-source-version |config |base |base |remote
              assert= |local $ choose-source-version |config |base |local |base
              assert= |same $ choose-source-version |config |base |same |same
              assert= true $ try
                do (choose-source-version |config |base |local |remote) false
                fn (_error) true
            :tags $ #{} :unit
        'file-change $ %{} 'CodeEntry
          :code $ quote $ defn file-change (db project sid op-id op-time)
            match (try-file-change db project sid op-id op-time)
              (:ok next-db) next-db
              (:err err) (raise err)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) source/SourceProject String String Number
            -> $ Map schema/WireValue schema/WireValue
        'refresh-files $ %{} 'CodeEntry
          :code $ quote $ defn refresh-files (previous current incoming)
            filter-map-kv (merge previous current incoming)
              fn (namespace _file)
                fn-type $ Fn String schema/FileEntry $ -> (MapEntryDecision String schema/FileEntry)
                match
                  choose-source-version namespace (get previous namespace) (get current namespace) (get incoming namespace)
                  (:none) (MapEntryDecision :drop)
                  (:some file) (MapEntryDecision :keep namespace file)
          :schema $ quote $ Fn (Map String schema/FileEntry) (Map String schema/FileEntry) (Map String schema/FileEntry)
            -> $ Map String schema/FileEntry
          :tests $ [] $ %{} 'TestEntry (:name |nonoverlap-add-remove-and-pending-namespace)
            :code $ quote $ let
                a $ %{} schema/FileEntry
                  :defs $ {}
                  :source-view None
                  :ns $ %{} schema/CodeEntry (:doc |)
                    :examples $ []
                    :source-entry None
                    :code $ schema/syntax->node ([] |ns |demo) |source 0
                b $ assoc a :ns $ assoc (:ns a) :doc |remote
                pending $ assoc a :ns $ assoc (:ns a) :doc |pending
                previous $ {} (|same a) (|remote a) (|pending a) (|removed a)
                current $ assoc previous |pending pending
                incoming $ {} (|same a) (|remote b) (|pending a) (|added b)
                next $ refresh-files previous current incoming
              assert= (Some pending) (get next |pending)
              assert= (Some b) (get next |remote)
              assert= (Some b) (get next |added)
              assert= None $ get next |removed
              assert= true $ try
                do
                  refresh-files previous current $ assoc incoming |pending b
                  , false
                fn (_error) true
            :tags $ #{} :unit
        'try-choose-source-version $ %{} 'CodeEntry
          :code $ quote $ defn try-choose-source-version (label previous current incoming)
            if (= current previous) (Result :ok incoming)
              if
                or (= incoming previous) (= incoming current)
                Result :ok current
                Result :err $ str "|Source changed while editor has pending changes: " label
          :schema $ quote $ Fn String T T T
            -> $ Result T String
            :generics T
            :where $ T Eq
        'try-file-change $ %{} 'CodeEntry
          :code $ quote $ defn try-file-change (db project _sid _op-id _op-time)
            let
                canonical $ source/restore-editor-state project None
                previous $ match (get db :saved-files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none) (raise "|Missing :saved-files in db")
                current $ match (get db :files)
                  (:some v)
                    decode-map-as v $ Map String app.schema/FileEntry
                  (:none) (raise "|Missing :files in db")
              match
                try-refresh-files previous current $ :files project
                (:err err) (Result :err err)
                (:ok files)
                  match
                    try-choose-source-version |configs
                      match (get db :saved-configs)
                        (:some v)
                          decode-map-as v $ Map Tag app.schema/WireValue
                        (:none) (raise "|Missing :saved-configs in db")
                      match (get db :configs)
                        (:some v)
                          decode-map-as v $ Map Tag app.schema/WireValue
                        (:none) (raise "|Missing :configs in db")
                      match (get canonical :configs)
                        (:some v)
                          decode-map-as v $ Map Tag app.schema/WireValue
                        (:none) (raise "|Missing :configs in canonical state")
                    (:err err) (Result :err err)
                    (:ok configs)
                      match
                        try-choose-source-version |entries
                          match (get db :saved-entries)
                            (:some v)
                              decode-map-as v $ Map String $ Map Tag app.schema/WireValue
                            (:none) (raise "|Missing :saved-entries in db")
                          match (get db :entries)
                            (:some v)
                              decode-map-as v $ Map String $ Map Tag app.schema/WireValue
                            (:none) (raise "|Missing :entries in db")
                          :entries project
                        (:err err) (Result :err err)
                        (:ok entries)
                          Result :ok $ -> db
                            assoc :package $ :package project
                            assoc :source-config $ :source-config project
                            assoc :source-revision $ :source-revision project
                            assoc :source-templates $ :source-templates project
                            assoc :source-manifest-revision $ :source-manifest-revision project
                            assoc :files files
                            assoc :saved-files $ :files project
                            assoc :configs configs
                            assoc :saved-configs $ match (get canonical :configs)
                              (:some v) v
                              (:none) (raise "|Missing :configs in canonical state")
                            assoc :entries entries
                            assoc :saved-entries $ :entries project
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) source/SourceProject String String Number
            -> $ Result (Map schema/WireValue schema/WireValue) String
        'try-refresh-files $ %{} 'CodeEntry
          :code $ quote $ defn try-refresh-files (previous current incoming)
            let
                all-keys $ .to-list $ keys (merge previous current incoming)
              loop
                  rem all-keys
                  acc $ assert-type ({}) (Map String schema/FileEntry)
                match (first rem)
                  (:none) (Result :ok acc)
                  (:some namespace)
                    let
                        more $ rest rem
                      match
                        try-choose-source-version namespace (get previous namespace) (get current namespace) (get incoming namespace)
                        (:err err) (Result :err err)
                        (:ok chosen)
                          match chosen
                            (:none) (recur more acc)
                            (:some file)
                              recur more $ assoc acc namespace file
          :schema $ quote $ Fn (Map String schema/FileEntry) (Map String schema/FileEntry) (Map String schema/FileEntry)
            -> $ Result (Map String schema/FileEntry) String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.watcher $ :require (app.source :as source) (app.schema :as schema) (app.util :as app-util)
    'app.updater.writer $ %{} 'FileEntry
      :defs $ {}
        'accept-project-save $ %{} 'CodeEntry
          :code $ quote $ defn accept-project-save (db receipt selected sid op-id op-time)
            -> (accept-source-save db receipt selected sid op-id op-time)
              assoc :saved-configs $ decode-map-as
                .unwrap-or (get db :configs) (app.util/empty-wire-map)
                Map app.schema/WireValue app.schema/WireValue
              assoc :saved-entries $ decode-map-as
                .unwrap-or (get db :entries) (app.util/empty-wire-map)
                Map String $ Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.source/SourceSave (Option String) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'accept-source-save $ %{} 'CodeEntry
          :code $ quote $ defn accept-source-save (db receipt selected sid op-id op-time)
            let
                revision $ match receipt
                  (:saved value) value
                  (:unchanged value) value
              assoc (save-files db selected sid op-id op-time) :source-revision revision
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.source/SourceSave (Option String) String String Number
            -> $ Map schema/WireValue schema/WireValue
          :tests $ [] $ %{} 'TestEntry
            :name |partial-save-baseline-and-revision-follow-the-receipt
            :code $ quote $ let
                entry $ schema/CodeEntry :doc |saved :code
                  schema/syntax->node ([] |ns |demo.main) |source 0
                  , :examples ([]) :source-entry None
                file $ schema/FileEntry :ns entry :defs ({}) :source-view None
                changed $ struct-with file $ :ns
                  struct-with entry $ :doc |pending
                db $ {} (:source-revision |old)
                  :files $ {} (|demo.main changed) (|demo.other changed)
                  :saved-files $ {} (|demo.main file) (|demo.other file) (|demo.removed file)
                  :users $ {} $ |fixture
                    {} $ :name "|合成成员"
                  :sessions $ {} $ |session
                    {} (:user-id |fixture)
                      :notifications $ []
                partial $ accept-source-save db (app.source/SourceSave :saved |new) (Some |demo.main) |session |op 42
                baseline $ decode-map-as
                  .unwrap $ get partial :saved-files
                  Map String app.schema/FileEntry
                removed $ accept-source-save partial (app.source/SourceSave :saved |next) (Some |demo.removed) |session |op2 43
                all-saved $ accept-source-save removed (app.source/SourceSave :unchanged |next) None |session |op3 44
                messages $ match (app.util/path-get-3 partial :sessions |session :notifications)
                  (:ok value)
                    decode-map-as value $ List $ Map Tag Dynamic
                  (:err _error) (raise |Missing-save-notification)
              assert= (Some |new) (get partial :source-revision)
              assert= (Some changed) (get baseline |demo.main)
              assert= (Some file) (get baseline |demo.other)
              assert= None $ get
                decode-map-as
                  .unwrap $ get removed :saved-files
                  Map String app.schema/FileEntry
                , |demo.removed
              assert= (get all-saved :files) (get all-saved :saved-files)
              assert= (Some |next) (get all-saved :source-revision)
              assert= 1 $ count messages
              assert= (Some "|合成成员 modified ns demo.main!")
                get
                  .unwrap $ first messages
                  , :text
            :tags $ #{} :unit
        'collapse $ %{} 'CodeEntry
          :code $ quote $ defn collapse (db idx session-id op-id op-time)
            decode-map-as
              app.util/path-update-3 db :sessions session-id :writer $ fn (writer)
                fn-type $ Fn (Option schema/WireValue)
                  -> $ Map schema/WireValue schema/WireValue
                let
                    fields $ decode-map-as
                      .unwrap-or writer $ app.util/empty-wire-map
                      Map app.schema/WireValue app.schema/WireValue
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get fields :stack) (app.util/empty-wire-list)
                  assoc
                    assoc fields :stack $ slice stack idx
                    , :pointer 0
              Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) Number String String Number
            -> $ Map schema/WireValue schema/WireValue
        'doc-set $ %{} 'CodeEntry
          :code $ quote $ defn doc-set (db bookmark docstring sid op-id op-time)
            write-bookmark-entry db bookmark $ assoc (read-bookmark-entry db bookmark) :doc docstring
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark String String String Number
            -> $ Map schema/WireValue schema/WireValue
        'draft-ns $ %{} 'CodeEntry
          :code $ quote $ defn draft-ns (db op-data sid op-id op-time)
            -> db $ app.util/path-update-3 :sessions sid :writer $ fn (writer)
              fn-type $ Fn (Option schema/WireValue)
                -> $ Map schema/WireValue schema/WireValue
                :open :decode
              assoc
                decode-map-as
                  .unwrap-or writer $ app.util/empty-wire-map
                  Map app.schema/WireValue app.schema/WireValue
                , :draft-ns op-data
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'edit $ %{} 'CodeEntry
          :code $ quote $ defn edit (db op-data session-id op-id op-time)
            let
                bookmark $ read-edit-bookmark op-data
              -> db
                app.util/path-update-3 :sessions session-id :writer $ push-bookmark bookmark false
                app.util/path-assoc-3 :sessions session-id :router $ schema/RouterView :editor
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'edit-ns $ %{} 'CodeEntry
          :code $ quote $ defn edit-ns (db sid op-id op-time)
            let
                writer $ to-writer db sid
              match (to-bookmark writer)
                (:some bookmark)
                  decode-map-as
                    app.util/path-update-3 db :sessions sid :writer $ push-bookmark
                      %bookmark :ns (app.bookmark/get-namespace bookmark) ([])
                      , false
                    Map app.schema/WireValue app.schema/WireValue
                (:none) db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'finish $ %{} 'CodeEntry
          :code $ quote $ defn finish (db sid op-id op-time)
            app.util/path-update-3 db :sessions sid :writer $ fn (writer)
              fn-type $ Fn (Option schema/WireValue)
                -> $ Map schema/WireValue schema/WireValue
              let
                  writer-map $ decode-map-as
                    .unwrap-or writer $ app.util/empty-wire-map
                    Map app.schema/WireValue app.schema/WireValue
                  pointer $ decode-map-as
                    .unwrap-or (get writer-map :pointer) 0
                    , Number
                  stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer-map :stack) (app.util/empty-wire-list)
                  next-stack $ if
                    > (count stack) pointer
                    dissoc-idx stack pointer
                    , stack
                -> writer-map (assoc :stack next-stack)
                  assoc :pointer $ if (> pointer 0) (dec pointer) pointer
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'focus $ %{} 'CodeEntry
          :code $ quote $ defn focus (db next-focus session-id op-id op-time)
            match (app.util/to-writer db session-id)
              (:none) db
              (:some writer)
                let
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , Number
                  decode-map-as
                    app.util/update-in-existing db ([] :sessions session-id :writer :stack pointer)
                      fn (raw-bookmark)
                        let
                            bookmark $ app.bookmark/read-bookmark raw-bookmark
                          match bookmark
                            (:def namespace definition _focus) (%bookmark :def namespace definition next-focus)
                            (:ns namespace _focus) (%bookmark :ns namespace next-focus)
                    Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (List String) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'go-down $ %{} 'CodeEntry
          :code $ quote $ defn go-down (db op-data session-id op-id op-time)
            match (app.util/to-writer db session-id)
              (:none) db
              (:some writer)
                let
                    tail? $ decode-map-as
                      .unwrap-or (get op-data :tail?) false
                      , Bool
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) (app.util/empty-wire-list)
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , Number
                  match (get stack pointer)
                    (:none) db
                    (:some raw-bm)
                      let
                          bookmark $ Bookmark raw-bm
                          target-expr $ read-bookmark-expr db bookmark
                          target-data $ :data target-expr
                        if
                          = 0 $ count target-data
                          , db $ -> db $ app.util/path-update-5 :sessions session-id :writer :stack pointer
                            fn (b)
                              fn-type $ Fn (Option schema/WireValue) (-> app.bookmark/%bookmark)
                              match b
                                (:some raw)
                                  app.bookmark/update-focus
                                    Bookmark $ app.bookmark/read-bookmark raw
                                    fn (focus)
                                      fn-type $ Fn (List String)
                                        -> $ List String
                                      match
                                        if tail? (get-max-key target-data) (get-min-key target-data)
                                        (:some k) (conj focus k)
                                        (:none) focus
                                (:none) (raise "|Missing bookmark at pointer")
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'go-left $ %{} 'CodeEntry
          :code $ quote $ defn go-left (db session-id op-id op-time)
            match (app.util/to-writer db session-id)
              (:none) db
              (:some writer)
                let
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) ([])
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , Number
                  match (get stack pointer)
                    (:none) db
                    (:some bookmark)
                      let
                          current-focus $ app.bookmark/get-focus bookmark
                        match (last current-focus)
                          (:none) db
                          (:some last-coord)
                            let
                                parent-focus $ butlast current-focus
                                parent-bookmark $ match bookmark
                                  (:def namespace definition _focus) (%bookmark :def namespace definition parent-focus)
                                  (:ns namespace _focus) (%bookmark :ns namespace parent-focus)
                                base-expr $ read-bookmark-expr db parent-bookmark
                                base-data $ :data base-expr
                                child-keys $ sort $ &set:to-list (keys base-data)
                                idx $ .unwrap-or (index-of child-keys last-coord) 0
                                next-coord $ if (= 0 idx) last-coord $ .unwrap-or
                                  .get child-keys $ dec idx
                                  , last-coord
                              focus db (conj parent-focus next-coord) session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'go-right $ %{} 'CodeEntry
          :code $ quote $ defn go-right (db session-id op-id op-time)
            match (app.util/to-writer db session-id)
              (:none) db
              (:some writer)
                let
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) ([])
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , Number
                  match (get stack pointer)
                    (:none) db
                    (:some bookmark)
                      let
                          current-focus $ app.bookmark/get-focus bookmark
                        match (last current-focus)
                          (:none) db
                          (:some last-coord)
                            let
                                parent-focus $ butlast current-focus
                                parent-bookmark $ match bookmark
                                  (:def namespace definition _focus) (%bookmark :def namespace definition parent-focus)
                                  (:ns namespace _focus) (%bookmark :ns namespace parent-focus)
                                base-expr $ read-bookmark-expr db parent-bookmark
                                base-data $ :data base-expr
                                child-keys $ sort $ &set:to-list (keys base-data)
                                idx $ .unwrap-or (index-of child-keys last-coord) 0
                                next-coord $ if
                                  = idx $ dec $ .len child-keys
                                  , last-coord $ .unwrap-or
                                    .get child-keys $ inc idx
                                    , last-coord
                              focus db (conj parent-focus next-coord) session-id op-id op-time
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'go-up $ %{} 'CodeEntry
          :code $ quote $ defn go-up (db session-id op-id op-time)
            match (app.util/to-writer db session-id)
              (:none) db
              (:some writer)
                let
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer :stack) ([])
                    pointer $ decode-map-as
                      .unwrap-or (get writer :pointer) 0
                      , Number
                  match (get stack pointer)
                    (:none) db
                    (:some bookmark)
                      match (app.bookmark/get-parent bookmark)
                        (:some parent)
                          focus db (app.bookmark/get-focus parent) session-id op-id op-time
                        (:none) db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'hide-peek $ %{} 'CodeEntry
          :code $ quote $ defn hide-peek (db op-data sid op-id op-time) (app.util/path-assoc-4 db :sessions sid :writer :peek-def None)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'move-next $ %{} 'CodeEntry
          :code $ quote $ defn move-next (db sid op-id op-time)
            -> db $ app.util/path-update-3 :sessions sid :writer $ fn (writer)
              fn-type $ Fn (Option schema/WireValue)
                -> $ Map schema/WireValue schema/WireValue
              let
                  writer-map $ decode-map-as
                    .unwrap-or writer $ app.util/empty-wire-map
                    Map app.schema/WireValue app.schema/WireValue
                  pointer $ decode-map-as
                    .unwrap-or (get writer-map :pointer) 0
                    , Number
                  stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer-map :stack) (app.util/empty-wire-list)
                assoc writer-map :pointer $ if
                  >= pointer $ dec $ count stack
                  , pointer $ inc pointer
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'move-order $ %{} 'CodeEntry
          :code $ quote $ defn move-order (db op-map sid op-id op-time)
            let
                from-idx $
                  get op-map :from
                  , .unwrap-or 0
                to-idx $
                  get op-map :to
                  , .unwrap-or 0
              decode-map-as
                app.util/path-update-3 db :sessions sid :writer $ fn (writer)
                  fn-type $ Fn (Option schema/WireValue)
                    -> $ Map schema/WireValue schema/WireValue
                  let
                      writer-map $ decode-map-as
                        .unwrap-or writer $ app.util/empty-wire-map
                        Map app.schema/WireValue app.schema/WireValue
                      pointer $ decode-map-as
                        .unwrap-or (get writer-map :pointer) 0
                        , Number
                      stack $ app.bookmark/read-bookmarks $ .unwrap-or (get writer-map :stack) (app.util/empty-wire-list)
                      next-pointer $ cond
                          = pointer from-idx
                          , to-idx
                        (or (< pointer (.unwrap-or (min ([] from-idx to-idx)) 0)) (> pointer (.unwrap-or (max ([] from-idx to-idx)) 0)))
                          , pointer
                        true $ if (> from-idx to-idx) (inc pointer) (dec pointer)
                    match (get stack from-idx)
                      (:none) writer-map
                      (:some moved)
                        let
                            next-stack $ if (< from-idx to-idx)
                              concat
                                slice stack 0 $ Some from-idx
                                slice stack (inc from-idx)
                                  Some $ inc to-idx
                                [] moved
                                slice stack $ inc to-idx
                              concat
                                slice stack 0 $ Some to-idx
                                [] moved
                                slice stack to-idx $ Some from-idx
                                if
                                  >= (inc from-idx) (.len stack)
                                  []
                                  slice stack $ inc from-idx
                          -> writer-map (assoc :pointer next-pointer) (assoc :stack next-stack)
                Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (Map Tag Number) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'move-previous $ %{} 'CodeEntry
          :code $ quote $ defn move-previous (db sid op-id op-time)
            -> db $ app.util/path-update-3 :sessions sid :writer $ fn (writer)
              fn-type $ Fn (Option schema/WireValue)
                -> $ Map schema/WireValue schema/WireValue
              let
                  writer-map $ decode-map-as
                    .unwrap-or writer $ app.util/empty-wire-map
                    Map app.schema/WireValue app.schema/WireValue
                  pointer $ decode-map-as
                    .unwrap-or (get writer-map :pointer) 0
                    , Number
                assoc writer-map :pointer $ if (> pointer 0) (dec pointer) 0
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'paste $ %{} 'CodeEntry
          :code $ quote $ defn paste (db op-data sid op-id op-time)
            match
              to-bookmark $ to-writer db sid
              (:none) db
              (:some bookmark)
                match
                  try-decode-map-as op-data $ List app.schema/WireValue
                  (:ok _items)
                    let
                        author $ match (app.util/path-get-3 db :sessions sid :user-id)
                          (:ok value)
                            match (app.schema/optional-legacy-value value)
                              (:none) |
                              (:some _present) (decode-map-as value String)
                          (:err error)
                            if (empty? error) | $ raise error
                      write-bookmark-node db bookmark $ cirru->tree op-data author op-time
                  (:err _error) db
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'pick-node $ %{} 'CodeEntry
          :code $ quote $ defn pick-node (db op-data sid op-id op-time)
            match (to-writer db sid)
              (:none) db
              (:some writer)
                match (get writer :picker-mode)
                  (:none) db
                  (:some raw-picker)
                    let
                        user-id $ decode-map-as
                          app.util/get-required-path db $ [] :sessions sid :user-id
                          , String
                        bookmark $ app.bookmark/read-bookmark raw-picker
                        syntax $ app.util/normalize-cirru op-data
                        node $ schema/syntax->node syntax user-id op-time
                        updated $ write-bookmark-node db bookmark node
                        code $ match (try-decode-map-as op-data String)
                          (:ok text) text
                          (:err _error)
                            let
                                printed $ stringify-s-expr syntax
                              if
                                > (count printed) 40
                                str
                                  slice printed 0 $ Some 40
                                  , |...
                                , printed
                      decode-map-as
                        -> updated
                          app.util/path-assoc-3 :sessions sid :writer $ dissoc writer :picker-mode
                          app.util/path-update-3 :sessions sid :notifications $ push-info op-id op-time $ str "|picked " code
                        Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
            :features :io
        'picker-mode $ %{} 'CodeEntry
          :code $ quote $ defn picker-mode (db session-id op-id op-time)
            app.util/path-update-3 db :sessions session-id :writer $ fn (writer)
              fn-type $ Fn (Option schema/WireValue)
                -> $ Map schema/WireValue schema/WireValue
              let
                  writer-map $ decode-map-as
                    .unwrap-or writer $ app.util/empty-wire-map
                    Map app.schema/WireValue app.schema/WireValue
                if
                    get writer-map :picker-mode
                    , .some?
                  dissoc writer-map :picker-mode
                  match (to-bookmark writer)
                    (:some bookmark) (assoc writer-map :picker-mode bookmark)
                    (:none) writer-map
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'point-to $ %{} 'CodeEntry
          :code $ quote $ defn point-to (db op-data session-id op-id op-time) (app.util/path-assoc-4 db :sessions session-id :writer :pointer op-data)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'read-bookmark-entry $ %{} 'CodeEntry
          :code $ quote $ defn read-bookmark-entry (db bookmark)
            let
                file $ read-bookmark-file db bookmark
              match bookmark
                (:ns _namespace _focus) (:ns file)
                (:def _namespace definition _focus)
                  match
                    get (:defs file) definition
                    (:some entry) entry
                    (:none)
                      raise $ str "|Missing definition in bookmark: " definition
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark (-> schema/CodeEntry)
        'read-bookmark-expr $ %{} 'CodeEntry
          :code $ quote $ defn read-bookmark-expr (db bookmark)
            match (read-bookmark-node db bookmark)
              (app.schema/CirruExprShape expr) expr
              _ $ raise "|Expected Cirru expression node"
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark (-> schema/CirruExprShape)
        'read-bookmark-file $ %{} 'CodeEntry
          :code $ quote $ defn read-bookmark-file (db bookmark)
            decode-map-as
              app.util/get-required-path db $ [] :files $ app.bookmark/get-namespace bookmark
              , app.schema/FileEntry
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark (-> schema/FileEntry) (:open :decode)
        'read-bookmark-node $ %{} 'CodeEntry
          :code $ quote $ defn read-bookmark-node (db bookmark)
            let
                entry $ read-bookmark-entry db bookmark
                root $ schema/read-node $ :code entry
              match
                schema/node-at-path root $ app.bookmark/get-focus bookmark
                (:some node) node
                (:none) (raise "|Missing node at bookmark focus")
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark (-> schema/CirruNode)
        'read-edit-bookmark $ %{} 'CodeEntry
          :doc "|Check anonymous wire :ns / :def targets, validate String payloads and construct a local bookmark with the existing empty focus path."
          :code $ quote $ defn read-edit-bookmark (raw)
            match (try-decode-map-as raw app.schema/BookmarkTarget)
              (:ok target)
                match target
                  (:ns namespace)
                    %bookmark :ns namespace $ []
                  (:def namespace definition)
                    %bookmark :def namespace definition $ []
                  (:entry _entry) (raise "|Unknown editor bookmark target")
              (:err _e)
                match (try-decode-map-as raw app.bookmark/%bookmark)
                  (:ok bookmark)
                    match bookmark
                      (:ns namespace _focus)
                        %bookmark :ns namespace $ []
                      (:def namespace definition _focus)
                        %bookmark :def namespace definition $ []
                  (:err _e2) (raise "|Expected editor bookmark target enum")
          :schema $ quote $ Fn Input (-> app.bookmark/%bookmark) (:generics Input)
        'remove-idx $ %{} 'CodeEntry
          :code $ quote $ defn remove-idx (db idx session-id op-id op-time)
            decode-map-as
              app.util/path-update-3 db :sessions session-id :writer $ fn (writer)
                fn-type $ Fn (Option schema/WireValue)
                  -> $ Map schema/WireValue schema/WireValue
                let
                    fields $ decode-map-as
                      .unwrap-or writer $ app.util/empty-wire-map
                      Map app.schema/WireValue app.schema/WireValue
                    stack $ app.bookmark/read-bookmarks $ .unwrap-or (get fields :stack) (app.util/empty-wire-list)
                    pointer $ decode-map-as
                      .unwrap-or (get fields :pointer) 0
                      , Number
                  assoc
                    assoc fields :stack $ dissoc-idx stack idx
                    , :pointer $ if
                      and (> pointer 0) (<= idx pointer)
                      dec pointer
                      , pointer
              Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) Number String String Number
            -> $ Map schema/WireValue schema/WireValue
        'save-files $ %{} 'CodeEntry
          :code $ quote $ defn save-files (db selected sid op-id op-time)
            let
                files $ decode-map-as
                  .unwrap-or (get db :files) (app.util/empty-wire-map)
                  Map String app.schema/FileEntry
                saved $ decode-map-as
                  .unwrap-or (get db :saved-files) (app.util/empty-wire-map)
                  Map String app.schema/FileEntry
                next-saved $ match selected
                  (:none) files
                  (:some name)
                    match (get files name)
                      (:some file) (assoc saved name file)
                      (:none) (dissoc saved name)
                users $ decode-map-as
                  .unwrap-or (get db :users) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
                author $ match (app.util/path-get-3 db :sessions sid :user-id)
                  (:ok raw-id)
                    match (app.schema/optional-legacy-value raw-id)
                      (:none) |Guest
                      (:some _present)
                        let
                            user $ .unwrap-or
                              get users $ decode-map-as raw-id 'String
                              app.util/empty-wire-map
                          .unwrap-or
                            app.schema/read-optional-text $ get user :name
                            , |Guest
                  (:err _error) |Guest
                description $ match selected
                  (:none) "| saved files!"
                  (:some name) (str "| modified ns " name |!)
                sessions $ decode-map-as
                  .unwrap-or (get db :sessions) (app.util/empty-wire-map)
                  Map String $ Map app.schema/WireValue app.schema/WireValue
              -> db (assoc :saved-files next-saved)
                assoc :sessions $ filter-map-kv sessions $ fn (session-id session)
                  fn-type $ Fn String (Map schema/WireValue schema/WireValue)
                    -> $ MapEntryDecision String $ Map schema/WireValue schema/WireValue
                  MapEntryDecision :keep session-id $ assoc session :notifications $
                    push-info op-id op-time $ str author description
                    get session :notifications
                dissoc :ir
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (Option String) String String Number
            -> $ Map schema/WireValue schema/WireValue
        'select $ %{} 'CodeEntry
          :code $ quote $ defn select (db op-data session-id op-id op-time)
            let
                bookmark $ read-edit-bookmark op-data
              -> db
                app.util/path-update-3 :sessions session-id :writer $ push-bookmark bookmark false
                app.util/path-assoc-3 :sessions session-id :router $ schema/RouterView :editor
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue String String Number
            -> $ Map schema/WireValue schema/WireValue
        'write-bookmark-entry $ %{} 'CodeEntry
          :code $ quote $ defn write-bookmark-entry (db bookmark entry)
            let
                file $ read-bookmark-file db bookmark
                next-file $ match bookmark
                  (:ns _namespace _focus) (assoc file :ns entry)
                  (:def _namespace definition _focus)
                    assoc file :defs $ assoc (:defs file) definition entry
              decode-map-as
                app.util/path-assoc-2 db :files (app.bookmark/get-namespace bookmark) next-file
                Map app.schema/WireValue app.schema/WireValue
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark schema/CodeEntry
            -> $ Map schema/WireValue schema/WireValue
        'write-bookmark-node $ %{} 'CodeEntry
          :code $ quote $ defn write-bookmark-node (db bookmark node)
            let
                entry $ read-bookmark-entry db bookmark
                path $ app.bookmark/get-focus bookmark
                next-node $ if (empty? path) node $ schema/assoc-node-path
                  schema/read-expr $ :code entry
                  , path node
              write-bookmark-entry db bookmark $ assoc entry :code next-node
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) app.bookmark/%bookmark schema/CirruNode
            -> $ Map schema/WireValue schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater.writer $ :require
          app.util.stack :refer $ push-bookmark
          app.util.list :refer $ dissoc-idx
          app.schema :as schema
          bisection-key.util :refer $ get-min-key get-max-key
          app.bookmark :refer $ %bookmark Bookmark
          app.util :refer $ bookmark->path to-writer to-bookmark push-info cirru->tree stringify-s-expr
    'app.util $ %{} 'FileEntry
      :defs $ {}
        'DataPathSegment $ %{} 'CodeEntry
          :code $ quote $ defunion DataPathSegment Tag Number
          :schema $ quote UnionDef
        'ImportBinding $ %{} 'CodeEntry
          :code $ quote $ defenum ImportBinding (:as String) (:refer String)
          :schema $ quote EnumDef
        'SymbolReference $ %{} 'CodeEntry
          :code $ quote $ def SymbolReference
            defenum SymbolReference (:qualified String String) (:unqualified String)
          :schema $ quote EnumDef
        'as-wire-map $ %{} 'CodeEntry
          :code $ quote $ defn as-wire-map (v)
            match v
              (Map m) m
              _ $ empty-wire-map
          :schema $ quote $ Fn schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'bookmark->path $ %{} 'CodeEntry
          :code $ quote $ defn bookmark->path (bookmark) (app.bookmark/to-path bookmark)
          :schema $ quote $ Fn app.bookmark/%bookmark
            -> $ List app.bookmark/PathSegment
        'bookmark-full-str $ %{} 'CodeEntry
          :code $ quote $ defn bookmark-full-str (bookmark)
            match bookmark
              (:def ns' def' f) (str ns' |/ def')
              (:ns ns' f) (str ns' |/)
          :schema $ quote $ Fn app.bookmark/%bookmark (-> String)
        'cirru->tree $ %{} 'CodeEntry
          :code $ quote $ defn cirru->tree (xs author timestamp)
            schema/syntax->node (normalize-cirru xs) author timestamp
          :schema $ quote $ Fn Input String Number (-> schema/CirruNode) (:generics Input) (:features :io)
        'empty-wire-list $ %{} 'CodeEntry
          :code $ quote $ defn empty-wire-list ()
            assert-type ([]) (List schema/WireValue)
          :schema $ quote $ Fn
            -> $ List schema/WireValue
        'empty-wire-map $ %{} 'CodeEntry
          :code $ quote $ defn empty-wire-map ()
            assert-type ({}) (Map schema/WireValue schema/WireValue)
          :schema $ quote $ Fn
            -> $ Map schema/WireValue schema/WireValue
        'expr? $ %{} 'CodeEntry
          :code $ quote $ defn expr? (x)
            match (try-decode-map-as x schema/CirruExprShape)
              (:ok _) true
              (:err _) false
          :schema $ quote $ Fn Input (-> Bool) (:generics Input)
        'find-first $ %{} 'CodeEntry
          :code $ quote $ defn find-first (f xs)
            find xs $ fn (x) (f x)
          :schema $ quote $ Fn
            Fn T $ -> Bool
            List T
            -> $ Option T
            :generics T
        'get-required-path $ %{} 'CodeEntry
          :doc "|Read a required editor path; propagate missing/shape errors instead of converting failure into absence."
          :code $ quote $ defn get-required-path (data path)
            match (path-get-list data path)
              (:some value) value
              (:none) (raise "|Required editor path unavailable")
          :schema $ quote $ Fn schema/WireValue (List schema/WireValue) (-> schema/WireValue)
        'kinds $ %{} 'CodeEntry
          :code $ quote $ def kinds (#{} :ns :def)
          :schema $ quote $ Set Tag
        'leaf? $ %{} 'CodeEntry
          :code $ quote $ defn leaf? (x)
            match (try-decode-map-as x schema/CirruLeafShape)
              (:ok _) true
              (:err _) false
          :schema $ quote $ Fn Input (-> Bool) (:generics Input)
        'normalize-cirru $ %{} 'CodeEntry
          :doc "|Checked legacy Cirru input boundary. Preserve quoted wrappers and recursively normalize valid String/List syntax; reject unsupported values instead of inserting nil nodes."
          :code $ quote $ defn normalize-cirru (raw)
            if (cirru-quote? raw)
              normalize-legacy-cirru-data $ decode-map-as (&cirru-quote:to-list raw) schema/CirruSyntax
              normalize-legacy-cirru-data $ decode-map-as raw schema/CirruSyntax
          :schema $ quote $ Fn Input (-> schema/CirruSyntax) (:generics Input)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-quoted-syntax-boundary)
            :code $ quote $ do
              assert=
                [] |keep ([] "|中文" "|🐈") ([])
                normalize-cirru $ [] |keep ([] "|中文" "|🐈") ([])
              assert=
                [] |keep $ [] "|中文"
                normalize-cirru $ cirru-quote $ keep ("中文")
            :tags $ #{} :unit
        'normalize-legacy-cirru-data $ %{} 'CodeEntry
          :doc "|Unwrap legacy enum/CirruQuote wrappers and recursively normalize checked String/List syntax to CirruSyntax; reject unsupported leaves."
          :code $ quote $ defn normalize-legacy-cirru-data (raw)
            match raw
              (String text) (assert-type text schema/CirruSyntax)
              (List items)
                assert-type (map items normalize-legacy-cirru-data) schema/CirruSyntax
          :schema $ quote $ Fn schema/CirruSyntax (-> schema/CirruSyntax)
        'now! $ %{} 'CodeEntry
          :code $ quote $ defn now! () (js-ffi.shared/now-ms)
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'parse-def $ %{} 'CodeEntry
          :code $ quote $ defn parse-def (text)
            let
                clean-text $ &str:replace text |@ |
              if (&str:includes? clean-text |/)
                let
                    pieces $ split clean-text |/
                  SymbolReference :qualified
                    .unwrap-or (.get pieces 0) |
                    .unwrap-or (.get pieces 1) |
                let
                    dot $ .unwrap-or (str-find-index clean-text |.) -1
                  SymbolReference :unqualified $ if (&>= dot 0) (&str:slice clean-text 0 dot) clean-text
          :schema $ quote $ Fn String (-> SymbolReference)
        'parse-deps $ %{} 'CodeEntry
          :code $ quote $ defn parse-deps (form)
            match form
              (String _leaf) ({})
              (List members)
                let
                    clause $ find (slice members 2)
                      fn (item)
                        fn-type $ Fn schema/CirruSyntax $ -> Bool
                        match item
                          (String _text) false
                          (List values)
                            match (first values)
                              (:none) false
                              (:some head)
                                match head
                                  (String text) (= text |:require)
                                  (List _nested) false
                  match clause
                    (:none) ({})
                    (:some section)
                      match section
                        (String _text) ({})
                        (List rules)
                          fold (rest rules) ({})
                            fn (result item)
                              fn-type $ Fn (Map String ImportBinding) schema/CirruSyntax $ -> (Map String ImportBinding)
                              match item
                                (String _text) result
                                (List rule)
                                  merge result $ parse-require rule
          :schema $ quote $ Fn schema/CirruSyntax
            -> $ Map String ImportBinding
            :features :io
        'parse-require $ %{} 'CodeEntry
          :code $ quote $ defn parse-require (rule)
            match (first rule)
              (:none) ({})
              (:some first-item)
                let
                    piece $ match first-item
                      (String marker)
                        if (= marker |[]) (rest rule) rule
                      (List _members) rule
                  match (.get piece 0)
                    (:none) ({})
                    (:some raw-ns)
                      match (.get piece 1)
                        (:none) ({})
                        (:some raw-method)
                          match (.get piece 2)
                            (:none) ({})
                            (:some extra)
                              let
                                  namespace $ decode-map-as raw-ns String
                                  method $ decode-map-as raw-method String
                                match method
                                  |:as $ let
                                      alias $ decode-map-as extra String
                                    {} $ alias $ ImportBinding :as namespace
                                  |:refer $ match extra
                                    (String _invalid) (raise "|Expected a list of referred names")
                                    (List names)
                                      fold names ({})
                                        fn (result name)
                                          fn-type $ Fn (Map String ImportBinding) schema/CirruSyntax $ -> (Map String ImportBinding)
                                          let
                                              text $ decode-map-as name String
                                            if (= text |[]) result $ assoc result text $ ImportBinding :refer namespace
                                  |:default $ let
                                      text $ decode-map-as extra String
                                    {} $ text $ ImportBinding :refer namespace
                                  _ $ do (println "|Unknown referring:" piece) ({})
          :schema $ quote $ Fn (List schema/CirruSyntax)
            -> $ Map String ImportBinding
            :features :io
        'path-assoc-2 $ %{} 'CodeEntry
          :code $ quote $ defn path-assoc-2 (m k1 k2 v)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ assoc m1 k2 v
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'path-assoc-3 $ %{} 'CodeEntry
          :code $ quote $ defn path-assoc-3 (m k1 k2 k3 v)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-assoc-2 m1 k2 k3 v
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'path-assoc-4 $ %{} 'CodeEntry
          :code $ quote $ defn path-assoc-4 (m k1 k2 k3 k4 v)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-assoc-3 m1 k2 k3 k4 v
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'path-assoc-5 $ %{} 'CodeEntry
          :code $ quote $ defn path-assoc-5 (m k1 k2 k3 k4 k5 v)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-assoc-4 m1 k2 k3 k4 k5 v
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'path-assoc-list $ %{} 'CodeEntry
          :code $ quote $ defn path-assoc-list (m path value)
            match (first path)
              (:none) m
              (:some k)
                let
                    more $ rest path
                  if (empty? more) (assoc m k value)
                    let
                        sub $ match (get m k)
                          (:some x) (as-wire-map x)
                          (:none) (empty-wire-map)
                      assoc m k $ path-assoc-list sub more value
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (List schema/WireValue) schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'path-get-1 $ %{} 'CodeEntry
          :code $ quote $ defn path-get-1 (m k1)
            match (get m k1)
              (:some v) (Result :ok v)
              (:none) (Result :err |)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue
            -> $ Result schema/WireValue String
        'path-get-2 $ %{} 'CodeEntry
          :code $ quote $ defn path-get-2 (m k1 k2)
            match (get m k1)
              (:some v1)
                match (wire-get v1 k2)
                  (:some v2) (Result :ok v2)
                  (:none) (Result :err |)
              (:none) (Result :err |)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue
            -> $ Result schema/WireValue String
        'path-get-3 $ %{} 'CodeEntry
          :code $ quote $ defn path-get-3 (m k1 k2 k3)
            match (path-get-2 m k1 k2)
              (:ok v2)
                match (wire-get v2 k3)
                  (:some v3) (Result :ok v3)
                  (:none) (Result :err |)
              (:err e) (Result :err e)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue
            -> $ Result schema/WireValue String
        'path-get-4 $ %{} 'CodeEntry
          :code $ quote $ defn path-get-4 (m k1 k2 k3 k4)
            match (path-get-3 m k1 k2 k3)
              (:ok v3)
                match (wire-get v3 k4)
                  (:some v4) (Result :ok v4)
                  (:none) (Result :err |)
              (:err e) (Result :err e)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            -> $ Result schema/WireValue String
        'path-get-5 $ %{} 'CodeEntry
          :code $ quote $ defn path-get-5 (m k1 k2 k3 k4 k5)
            match (path-get-4 m k1 k2 k3 k4)
              (:ok v4)
                match (wire-get v4 k5)
                  (:some v5) (Result :ok v5)
                  (:none) (Result :err |)
              (:err e) (Result :err e)
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            -> $ Result schema/WireValue String
        'path-get-list $ %{} 'CodeEntry
          :code $ quote $ defn path-get-list (data path)
            loop
                cur data
                rem path
              match (first rem)
                (:none) (Some cur)
                (:some k)
                  match (wire-get cur k)
                    (:some next)
                      recur next $ rest rem
                    (:none) None
          :schema $ quote $ Fn schema/WireValue (List schema/WireValue)
            -> $ Option schema/WireValue
        'path-update-2 $ %{} 'CodeEntry
          :code $ quote $ defn path-update-2 (m k1 k2 f)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
                cur $ get m1 k2
              assoc m k1 $ assoc m1 k2 $ f cur
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue
            Fn (Option schema/WireValue) (-> schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
        'path-update-3 $ %{} 'CodeEntry
          :code $ quote $ defn path-update-3 (m k1 k2 k3 f)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-update-2 m1 k2 k3 f
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue
            Fn (Option schema/WireValue) (-> schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
        'path-update-4 $ %{} 'CodeEntry
          :code $ quote $ defn path-update-4 (m k1 k2 k3 k4 f)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-update-3 m1 k2 k3 k4 f
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            Fn (Option schema/WireValue) (-> schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
        'path-update-5 $ %{} 'CodeEntry
          :code $ quote $ defn path-update-5 (m k1 k2 k3 k4 k5 f)
            let
                m1 $ match (get m k1)
                  (:some x) (as-wire-map x)
                  (:none) (empty-wire-map)
              assoc m k1 $ path-update-4 m1 k2 k3 k4 k5 f
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) schema/WireValue schema/WireValue schema/WireValue schema/WireValue schema/WireValue
            Fn (Option schema/WireValue) (-> schema/WireValue)
            -> $ Map schema/WireValue schema/WireValue
        'prepend-data $ %{} 'CodeEntry
          :code $ quote $ defn prepend-data (x) ([] :data x)
          :schema $ quote $ Fn Number
            -> $ List DataPathSegment
        'push-info $ %{} 'CodeEntry
          :code $ quote $ defn push-info (op-id op-time text) (push-notification :info op-id op-time text)
          :schema $ quote $ Fn String Number String
            -> $ Fn (Option schema/WireValue) (-> schema/WireValue)
        'push-notification $ %{} 'CodeEntry
          :code $ quote $ defn push-notification (kind op-id op-time text)
            fn (xs)
              fn-type $ Fn (Option schema/WireValue) (-> schema/WireValue)
              let
                  cur $ match xs
                    (:some v)
                      decode-map-as v $ List app.schema/WireValue
                    (:none) (empty-wire-list)
                  entry $ -> (empty-wire-map) (assoc :id op-id) (assoc :kind kind) (assoc :text text) (assoc :time op-time)
                assert-type (conj cur entry) schema/WireValue
          :schema $ quote $ Fn Tag String Number String
            -> $ Fn (Option schema/WireValue) (-> schema/WireValue)
        'push-warning $ %{} 'CodeEntry
          :code $ quote $ defn push-warning (op-id op-time text) (push-notification :warning op-id op-time text)
          :schema $ quote $ Fn String Number String
            -> $ Fn (Option schema/WireValue) (-> schema/WireValue)
        'stringify-s-expr $ %{} 'CodeEntry
          :code $ quote $ defn stringify-s-expr (x)
            match x
              (String text)
                if (includes? text "| ") (to-lispy-string text) text
              (List xs)
                str "|("
                  join-string (map xs stringify-s-expr) "| "
                  , "|)"
          :schema $ quote $ Fn schema/CirruSyntax (-> String)
          :tests $ [] $ %{} 'TestEntry (:name |recursive-syntax-rendering)
            :code $ quote $ do
              assert= |keep $ stringify-s-expr |keep
              assert= "|(f (g 中文) 🐈)" $ stringify-s-expr $ [] |f ([] |g "|中文") "|🐈"
              assert= "|()" $ stringify-s-expr $ []
            :tags $ #{} :unit
        'to-bookmark $ %{} 'CodeEntry
          :code $ quote $ defn to-bookmark (writer)
            match writer
              (:none) None
              (:some w)
                let
                    fields $ decode-map-as w $ Map Tag app.schema/WireValue
                    stack $ match (get fields :stack)
                      (:some s) (app.bookmark/read-bookmarks s)
                      (:none)
                        assert-type ([]) (List app.bookmark/%bookmark)
                    pointer $ match (get fields :pointer)
                      (:some p) (decode-map-as p 'Number)
                      (:none) 0
                  nth stack pointer
          :schema $ quote $ Fn (Option V)
            -> $ Option app.bookmark/%bookmark
            :generics V
          :tests $ [] $ %{} 'TestEntry
            :name |missing-writer-and-stale-pointer-have-no-bookmark
            :code $ quote $ let
                bookmark $ app.bookmark/%bookmark :ns |demo.main $ []
                writer $ {} (:pointer 3)
                  :stack $ [] bookmark
              assert= None $ to-bookmark None
              assert= None $ to-bookmark $ Some
                .unwrap $ try-parse-cirru-edn-as (format-cirru-edn writer) app.schema/WireValue
            :tags $ #{} :unit
        'to-writer $ %{} 'CodeEntry
          :doc "|Read an optional session writer: missing is None; malformed intermediate shapes and non-map writers fail explicitly."
          :code $ quote $ defn to-writer (db session-id)
            match (path-get-3 db :sessions session-id :writer)
              (:ok value)
                Some $ as-wire-map value
              (:err error)
                if (empty? error) None $ raise error
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) String
            -> $ Option $ Map schema/WireValue schema/WireValue
        'tree->cirru $ %{} 'CodeEntry
          :code $ quote $ defn tree->cirru (x) (schema/node->syntax x)
          :schema $ quote $ Fn schema/CirruNode (-> schema/CirruSyntax)
        'update-in-existing $ %{} 'CodeEntry
          :code $ quote $ defn update-in-existing (data path f)
            path-assoc-list data path $ f $ get-required-path data path
          :schema $ quote $ Fn (Map schema/WireValue schema/WireValue) (List schema/WireValue)
            Fn schema/WireValue $ -> schema/WireValue
            -> $ Map schema/WireValue schema/WireValue
        'wire-get $ %{} 'CodeEntry
          :code $ quote $ defn wire-get (v k)
            match v
              (Map m) (get m k)
              (List xs)
                match k
                  (Number i) (get xs i)
                  _ None
              _ None
          :schema $ quote $ Fn schema/WireValue schema/WireValue
            -> $ Option schema/WireValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util $ :require (app.schema :as schema) (bisection-key.core :as bisection)
          app.bookmark :refer $ Bookmark
    'app.util.compile $ %{} 'FileEntry
      :defs $ {}
        'CryptoModuleHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CryptoModuleHost
            .create-hash $ Fn app.util.compile/CryptoModuleHost String $ -> app.util.compile/HashHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
            :names $ {} $ :create-hash |createHash
          :schema $ quote Trait
        'HashHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HashHost
            .update $ Fn app.util.compile/HashHost String $ -> app.util.compile/HashHost
            .digest $ Fn app.util.compile/HashHost String $ -> String
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'md5 $ %{} 'CodeEntry
          :code $ quote $ defn md5 (s)
            let
                host $ js-cast crypto 'app.util.compile/CryptoModuleHost
                digest-state $ host .create-hash |md5
                updated $ digest-state .update s
              updated .digest |hex
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.compile $ :require (|crypto :default crypto)
    'app.util.detect $ %{} 'FileEntry
      :defs $ {}
        'ServerHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ServerHost
            .once $ Fn app.util.detect/ServerHost String Dynamic $ -> app.util.detect/ServerHost
            .listen $ Fn app.util.detect/ServerHost Number String $ -> app.util.detect/ServerHost
            .close $ Fn app.util.detect/ServerHost $ -> Unit
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :node)
          :schema $ quote Trait
        'port-taken? $ %{} 'CodeEntry
          :code $ quote $ defn port-taken? (port next-fn)
            let
                create-server $ js-cast net/createServer $ Fn (-> app.util.detect/ServerHost)
                tester $ create-server
              tester .once |error $ fn (err)
                fn-type $ Fn JsObject $ -> Unit
                let
                    taken? $ match
                      try-decode-map-as (js-ffi.contract/object-field |Error err |code) String
                      (:ok code) (= code |EADDRINUSE)
                      (:err _message) false
                  if taken? (next-fn None true)
                    next-fn
                      Some $ shared/normalize-error err
                      , false
              tester .once |listening $ fn ()
                fn-type $ Fn $ -> Unit
                tester .once |close $ fn ()
                  fn-type $ Fn $ -> Unit
                  next-fn None false
                tester .close
              tester .listen port |0.0.0.0
          :schema $ quote $ Fn Number
            Fn (Option shared/JsError) Bool $ -> Unit
            -> ServerHost
            :features :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.detect $ :require (|net :as net) (js-ffi.shared :as shared)
    'app.util.dom $ %{} 'FileEntry
      :defs $ {}
        'ClipboardHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ClipboardHost
            .write-text $ Fn app.util.dom/ClipboardHost String $ -> app.util.dom/ClipboardPromiseHost
            .read-text $ Fn app.util.dom/ClipboardHost $ -> app.util.dom/ClipboardPromiseHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:read-text |readText) (:write-text |writeText)
          :schema $ quote Trait
        'ClipboardPromiseHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ClipboardPromiseHost
            .then-text $ Fn app.util.dom/ClipboardPromiseHost
              Fn String $ -> Unit
              -> app.util.dom/ClipboardPromiseHost
            .catch-error $ Fn app.util.dom/ClipboardPromiseHost
              Fn JsObject $ -> Unit
              -> app.util.dom/ClipboardPromiseHost
            .then-value $ Fn app.util.dom/ClipboardPromiseHost
              Fn JsObject $ -> Unit
              -> app.util.dom/ClipboardPromiseHost
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} (:catch-error |catch) (:then-text |then) (:then-value |then)
          :schema $ quote Trait
        'NavigatorHost $ %{} 'CodeEntry
          :code $ quote $ deftrait NavigatorHost (:clipboard 'app.util.dom/ClipboardHost)
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'copy-silently! $ %{} 'CodeEntry
          :code $ quote $ defn copy-silently! (x)
            let
                navigator $ js-cast js/navigator 'app.util.dom/NavigatorHost
                clipboard $ .-clipboard navigator
                promise $ .write-text clipboard x
                handled $ .then-value promise $ fn (_)
                  fn-type $ Fn JsObject $ -> Unit
                  println |Copied.
                  , &unit
              .catch-error handled $ fn (error)
                fn-type $ Fn JsObject $ -> Unit
                js/console.error "|Failed to copy:" error
                , &unit
              , &unit
          :schema $ quote $ Fn String (-> Unit) (:features :io :js-ffi)
        'do-copy-logics! $ %{} 'CodeEntry
          :code $ quote $ defn do-copy-logics! (d! x message)
            let
                navigator $ js-cast js/navigator 'app.util.dom/NavigatorHost
                clipboard $ .-clipboard navigator
                promise $ .write-text clipboard x
                handled $ .then-value promise $ fn (_)
                  fn-type $ Fn JsObject $ -> Unit
                  d! $ app.schema/DispatchOp :notify/push-message $ [] (assert-type :info app.schema/WireValue) (assert-type message app.schema/WireValue)
                  , &unit
              .catch-error handled $ fn (error)
                fn-type $ Fn JsObject $ -> Unit
                js/console.error "|Failed to copy:" error
                d! $ app.schema/DispatchOp :notify/push-message $ [] (assert-type :error app.schema/WireValue)
                  assert-type (str "|Failed to copy! " error) app.schema/WireValue
                , &unit
              , &unit
          :schema $ quote $ Fn
            Fn *dispatch-op (-> Unit) (:features :io :state)
            , String String (-> Unit) (:features :io :js-ffi :state)
        'focus! $ %{} 'CodeEntry
          :code $ quote $ defn focus! ()
            js-ffi.browser/request-animation-frame! $ fn (timestamp)
              match (js-ffi.browser/query-selector |.cirru-focused)
                (:some target) (js-ffi.browser/element-focus! target)
                (:none) (println "|[Editor] .cirru-focused not found")
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'focus-search! $ %{} 'CodeEntry
          :code $ quote $ defn focus-search! ()
            js/setTimeout
              fn () $ match (js-ffi.browser/query-selector |.search-input)
                (:some target) (js-ffi.browser/element-focus! target)
                (:none) &unit
              , 200
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi)
        'prevent-default! $ %{} 'CodeEntry
          :code $ quote $ defn prevent-default! (event) (.prevent-default! event) &unit
          :schema $ quote $ Fn dom/DomEvent (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.dom $ :require
          respo.core :refer $ style
          respo.dom :as dom
          respo.render.html :refer $ style->html
          app.schema :as app-schema
    'app.util.env $ %{} 'FileEntry
      :defs $ {}
        'check-version! $ %{} 'CodeEntry
          :code $ quote $ defn check-version! ()
            let
                directory $ path/dirname $ url/fileURLToPath js/import.meta.url
                pkg $ js/JSON.parse $ fs/readFileSync (path/join directory |../package.json) |utf8
                version $ js-ffi.contract/expect-string |package.version $ js-ffi.contract/object-field |package pkg |version
                name $ js-ffi.contract/expect-string |package.name $ js-ffi.contract/object-field |package pkg |name
                color $ js-cast chalk 'app.server/ChalkHost
                promise $
                  js-cast latest-version $ Fn String $ -> js-ffi.shared/PromiseHost
                  , name
                requested $ .then! promise $ fn (raw)
                  fn-type $ Fn (JsNullish JsObject) (-> Unit)
                  let
                      current $ js-ffi.contract/expect-string |latest-version raw
                    println $ if (= version current) (str "|Running latest version " version)
                      .yellow color $ str "|Update is available tagged " current "|, current one is " version
                  , &unit
              .catch! requested $ fn (error)
                fn-type $ Fn (JsNullish JsObject) (-> Unit)
                let
                    detail $ js-ffi.shared/normalize-error error
                  eprintln $ .yellow color $ str "|Failed to request version: " (:message detail)
                , &unit
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'get-cli-configs! $ %{} 'CodeEntry
          :code $ quote $ defn get-cli-configs! ()
            {} $ :op $ node/env-or |op |
          :schema $ quote $ Fn
            -> $ Map Tag String
        'pick-http-port! $ %{} 'CodeEntry
          :code $ quote $ defn pick-http-port! (port next-fn)
            port-taken? port $ fn (err taken?)
              match err
                (:some e)
                  raise $ :message e
                (:none)
                  if taken?
                    do
                      println $ str |port: port |in-use
                      pick-http-port! (inc port) next-fn
                    next-fn port
              , &unit
          :schema $ quote $ Fn Number
            Fn Number $ -> Unit
            -> app.util.detect/ServerHost
            :features :io :js-ffi
        'pick-port! $ %{} 'CodeEntry
          :code $ quote $ defn pick-port! (port next-fn)
            port-taken? port $ fn (err taken?)
              match err
                (:some e)
                  raise $ :message e
                (:none)
                  if taken?
                    do
                      println $ str |port: port |in-use
                      pick-port! (inc port) next-fn
                    do
                      println $ str |port: port |ok-edit-on: $ str |http://editor.calcit-lang.org?port= port
                      next-fn port
              , &unit
          :schema $ quote $ Fn Number
            Fn Number $ -> Unit
            -> app.util.detect/ServerHost
            :features :io :js-ffi
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.env $ :require (|chalk :default chalk)
          app.util.detect :refer $ port-taken?
          |latest-version :default latest-version
          |path :as path
          |url :as url
          |fs :as fs
          js-ffi.node :as node
    'app.util.list $ %{} 'FileEntry
      :defs $ {}
        'compare-entry $ %{} 'CodeEntry
          :code $ quote $ defn compare-entry (new-x old-x)
            match new-x
              (:none)
                match old-x
                  (:none) :same
                  (:some _) :remove
              (:some new-value)
                match old-x
                  (:none) :add
                  (:some old-value)
                    if (= old-value new-value) :same :changed
          :schema $ quote $ Fn (Option T) (Option T) (-> Tag) (:generics T)
            :where $ T Eq
        'dissoc-idx $ %{} 'CodeEntry
          :code $ quote $ defn dissoc-idx (xs idx)
            if
              or (< idx 0)
                > idx $ dec $ count xs
              raise "|Index out of bound!"
            cond
                = 0 idx
                slice xs 1
              (= idx (dec (count xs)))
                butlast xs
              true $ concat (take xs idx)
                drop xs $ inc idx
          :schema $ quote $ Fn (List T) Number
            -> $ List T
            :generics T
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.list
    'app.util.shortcuts $ %{} 'FileEntry
      :defs $ {}
        'on-paste! $ %{} 'CodeEntry
          :code $ quote $ defn on-paste! (d!)
            let
                navigator $ js-cast js/navigator 'app.util.dom/NavigatorHost
                clipboard $ .-clipboard navigator
                promise $ .read-text clipboard
                handled $ .then-text promise $ fn (text)
                  fn-type $ Fn String $ -> Unit
                  println "|read from text..."
                  let
                      cirru-code $ parse-cirru-list text
                    match (first cirru-code)
                      (:some syntax)
                        d! $ app.schema/DispatchOp :writer/paste $ normalize-cirru syntax
                      (:none)
                        d! $ app.schema/DispatchOp :notify/push-message $ [] (assert-type :error app.schema/WireValue) (assert-type "|Not valid code" app.schema/WireValue)
                  , &unit
              .catch-error handled $ fn (error)
                fn-type $ Fn JsObject $ -> Unit
                js/console.error "|Not able to read from paste:" error
                d! $ app.schema/DispatchOp :notify/push-message $ [] (assert-type :error app.schema/WireValue) (assert-type "|Failed to paste!" app.schema/WireValue)
                , &unit
              , &unit
          :schema $ quote $ Fn
            Fn *dispatch-op (-> Unit) (:features :io :state)
            -> Unit
            :features :io :js-ffi :state
        'on-window-keydown $ %{} 'CodeEntry
          :code $ quote $ defn on-window-keydown (keyboard dispatch!)
            let
                meta? $ or (.-meta-key? keyboard) (.-ctrl-key? keyboard)
                shift? $ .-shift-key? keyboard
                code $ .-key-code keyboard
              cond
                  and meta? $ or (= code keycode/p) (= code keycode/o)
                  do
                    dispatch! $ app.updater.router/route-op $ app.updater.router/Route :search
                    focus-search!
                    .prevent-default! keyboard
                (and meta? (= code keycode/e))
                  dispatch! $ app.schema/DispatchOp :writer/edit-ns
                (and meta? (not shift?) (= code keycode/j))
                  do (.prevent-default! keyboard)
                    dispatch! $ app.schema/DispatchOp :writer/move-next
                (and meta? (not shift?) (= code keycode/i))
                  dispatch! $ app.schema/DispatchOp :writer/move-previous
                (and meta? (= code keycode/k))
                  dispatch! $ app.schema/DispatchOp :writer/finish
                (and meta? (= code keycode/s))
                  do (.prevent-default! keyboard)
                    dispatch! $ app.schema/DispatchOp :effect/save-files
                    dispatch! $ app.schema/DispatchOp :analyze/refresh-usages-dict
                (and meta? shift? (= code keycode/f))
                  dispatch! $ app.updater.router/route-op $ app.updater.router/Route :files
                (and meta? (not shift?) (= code keycode/period))
                  dispatch! $ app.schema/DispatchOp :writer/picker-mode
                true &unit
            , &unit
          :schema $ quote $ Fn js-ffi.browser/KeyboardEventHost
            Fn *dispatch-op (-> Unit) (:features :io :js-ffi :state)
            -> Unit
            :features :io :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.shortcuts $ :require (app.keycode :as keycode)
          app.util.dom :refer $ focus-search!
          app.util :refer $ normalize-cirru
          app.schema :as app-schema
    'app.util.stack $ %{} 'FileEntry
      :defs $ {}
        '=bookmark? $ %{} 'CodeEntry
          :code $ quote $ defn =bookmark? (a b)
            match a
              (:def a-ns a-def a-f)
                match b
                  (:def b-ns b-def b-f)
                    and (= a-ns b-ns) (= a-def b-def)
                  (:ns b-ns b-f) false
              (:ns a-ns a-f)
                match b
                  (:def b-ns b-def b-f) false
                  (:ns b-ns b-f) (= a-ns b-ns)
          :schema $ quote $ Fn app.bookmark/%bookmark app.bookmark/%bookmark (-> Bool)
        'index-of-bookmark $ %{} 'CodeEntry
          :code $ quote $ defn index-of-bookmark (stack bookmark idx)
            match (first stack)
              (:none) -1
              (:some first-bookmark)
                if (=bookmark? bookmark first-bookmark) idx $ recur (rest stack) bookmark $ inc idx
          :schema $ quote $ Fn (List app.bookmark/%bookmark) app.bookmark/%bookmark Number (-> Number)
        'push-bookmark $ %{} 'CodeEntry
          :code $ quote $ defn push-bookmark (bookmark forced?)
            fn (writer)
              fn-type $ Fn (Option app.schema/WireValue) (-> app.schema/WireValue)
              let
                  writer-fields $ match writer
                    (:some w) (app.util/as-wire-map w)
                    (:none) (app.util/empty-wire-map)
                  pointer $ match (get writer-fields :pointer)
                    (:some p) (decode-map-as p Number)
                    (:none) 0
                  stack $ match (get writer-fields :stack)
                    (:some s) (app.bookmark/read-bookmarks s)
                    (:none)
                      assert-type ([]) (List app.bookmark/%bookmark)
                  idx $ index-of-bookmark stack bookmark 0
                if
                  or forced? $ < idx 0
                  let
                      next-stack $ cond
                          empty? stack
                          [] bookmark
                        (= pointer (dec (count stack)))
                          conj stack bookmark
                        (match (get stack (inc pointer)) ((:some next-b) (=bookmark? bookmark next-b)) ((:none) false))
                          , stack
                        true $ concat
                          take stack $ inc pointer
                          [] bookmark
                          drop stack $ inc pointer
                      wstack $ map next-stack $ fn (b)
                        fn-type $ Fn app.bookmark/%bookmark $ -> app.schema/WireValue
                        assert-type b app.schema/WireValue
                    -> writer-fields (assoc :stack wstack)
                      assoc :pointer $ if (empty? stack) 0 $ inc pointer
                  -> writer-fields $ assoc :pointer idx
          :schema $ quote $ Fn app.bookmark/%bookmark Bool
            -> $ Fn (Option app.schema/WireValue) (-> app.schema/WireValue)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.util.stack $ :require (app.schema :as app-schema)

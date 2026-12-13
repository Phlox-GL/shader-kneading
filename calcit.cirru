
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.comp.bending $ %{} 'FileEntry
      :defs $ {} $ 'comp-bending
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-bending (states)
            let
                state $ schema/normalize-NState $ get states :data
              mesh $ {}
                :position $ [] 100 100
                :geometry $ {}
                  :attributes $ []
                    {} (:id |aVertexPosition) (:size 2)
                      :buffer $ [] -400 -400 400 -400 400 400 -400 400
                    {} (:id |aUvs) (:size 2)
                      :buffer $ [] -1 -1 1 -1 1 1 -1 1
                  :index $ [] 0 1 2 0 3 2
                :shader $ {}
                  :vertex-source $ inline-shader |bending.vert
                  :fragment-source $ inline-shader |bending.frag
                :draw-mode :triangles
                :uniforms $ js-cast
                  js-object $ :n $ :n state
                  quote phlox.schema/PhloxHostObject
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.bending
          :require
            phlox.core :refer $ mesh
            app.config :refer $ inline-shader
            app.schema :as schema
    'app.comp.container $ %{} 'FileEntry
      :defs $ {} $ 'comp-container
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-container (store)
            let
                states $ :states store
                tab $ :tab store
              container ({})
                match tab
                  :moon $ comp-moon-demo $ >> states :moon
                  :fake-3d $ comp-fake-3d $ >> states :fake-3d
                  :isohypse $ comp-isohypse $ >> states :isohypse
                  :star-trail $ comp-star-trail $ >> states :star-trail
                  :star-link $ comp-star-link
                  :wind-ring $ comp-wind-ring $ >> states :wind-ring
                  :bending $ comp-bending $ >> states :bending
                  :kaleidoscope $ comp-kaleidoscope $ >> states :kaleidoscope
                  :hyper-grid $ comp-hyper-grid $ >> states :hyper-grid
                  _ $ text $ {}
                    :text $ str "|Unknown tab " tab
                    :position $ [] 1 1
                    :style $ {} (:font-size 32) (:font-family "|Josefin Sans")
                      :fill $ hslx 10 100 70
                comp-tabs
                  [] ([] :moon |Moon) ([] :fake-3d "|Fake 3d") ([] :isohypse |Isohypse) ([] :star-link "|Star Link") ([] :star-trail "|Star Trail") ([] :wind-ring "|Wind Ring") ([] :bending |Bending) ([] :kaleidoscope |Kaleidoscope) ([] :hyper-grid "|Hyper Lens")
                  , tab
                    {} $ :position $ [] -448 -300
                    fn (t d!) (d! :tab t) &unit
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            phlox.core :refer $ container >> text hslx
            phlox.comp.tabs :refer $ comp-tabs
            app.comp.moon-demo :refer $ comp-moon-demo
            app.comp.fake-3d :refer $ comp-fake-3d
            app.comp.isohypse :refer $ comp-isohypse comp-wind-ring
            app.comp.star-trail :refer $ comp-star-trail comp-star-link
            app.comp.bending :refer $ comp-bending
            app.comp.kaleidoscope :refer $ comp-kaleidoscope
            app.comp.hyper-grid :refer $ comp-hyper-grid
    'app.comp.fake-3d $ %{} 'FileEntry
      :defs $ {}
        'comp-fake-3d $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-fake-3d (states)
            let
                state $ schema/normalize-NState $ get states :data
              mesh $ {}
                :position $ [] 0 0
                :geometry $ {}
                  :attributes $ [] $ {} (:id |aVertexPosition) (:size 3)
                    :buffer $ concat & $ ->
                      [] ([] -40 -40 0) ([] 40 -40 0) ([] 40 40 0) ([] -40 40 0) ([] -40 -40 -80) ([] 40 -40 -80) ([] 40 40 -80) ([] -40 40 -80)
                      map move-x
                      map transform-3d
                  :index $ concat & $ [] ([] 0 1) ([] 1 2) ([] 2 3) ([] 0 3) ([] 0 4) ([] 4 5) ([] 5 6) ([] 6 7) ([] 4 7) ([] 1 5) ([] 2 6) ([] 3 7)
                :draw-mode :line-strip
                :shader $ {}
                  :vertex-source $ inline-shader |fake-3d.vert
                  :fragment-source $ inline-shader |fake-3d.frag
                :uniforms $ js-cast
                  js-object $ :n $ :n state
                  quote phlox.schema/PhloxHostObject
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'move-x $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn move-x (point)
            -> point
              map $ fn (p) (* p 2)
              update 0 $ fn (x) (+ x 0)
              update 1 $ fn (y) (+ y 0)
              update 2 $ fn (z) (- z 1200)
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List Number
        'screen-vec $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def screen-vec ([] 120 50 -600)
          :examples $ []
          :schema $ quote $ List Number
        'square $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn square (x) (&* x x)
          :examples $ []
          :schema $ quote $ Fn Number (-> Number)
        'sum-squares $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn sum-squares (a b)
            &+ (&* a a) (&* b b)
          :examples $ []
          :schema $ quote $ Fn Number Number (-> Number)
        'transform-3d $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn transform-3d (point)
            let
                ; look-distance $ new-lookat-point
                ; look-distance screen-vec
                s $ noted "|back size of light cone?" 2
                x $ .unwrap $ nth point 0
                y $ .unwrap $ nth point 1
                z $ .unwrap $ nth point 2
                a $ .unwrap $ nth screen-vec 0
                b $ .unwrap $ nth screen-vec 1
                c $ .unwrap $ nth screen-vec 2
                r $ /
                  + (* a x) (* b y) (* c z)
                  + (square a) (square b) (square c)
                q $ / (+ s 1) (+ r s)
                L1 $ sqrt $ + (* a a b b)
                  square $ sum-squares a c
                  * b b c c
                y' $ *
                  /
                    + (* q y) (* b q s) (* -1 b s) (* -1 b)
                    sum-squares a c
                  , L1
                x' $ *
                  /
                    -
                      + (* q x) (* a q s) (* -1 s a) (* -1 a)
                      * y' $ / (* -1 a b) L1
                    , c -1
                  sqrt $ sum-squares a c
                z' $ negate r
              ; println $ [] x' y' z'
              -> ([] x' y' z')
                ; update 1 $ fn (v)
                  -> v (/ js/window.innerHeight) (* js/window.innerWidth)
                map $ fn (p) p
          :examples $ []
          :schema $ quote $ Fn (List Number)
            -> $ List Number
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.fake-3d
          :require
            phlox.core :refer $ mesh
            app.config :refer $ inline-shader
            app.schema :as schema
    'app.comp.hyper-grid $ %{} 'FileEntry
      :defs $ {} $ 'comp-hyper-grid
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-hyper-grid (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ schema/normalize-HyperState $ get states :data
                shift $ :shift state
              group ({})
                mesh $ {}
                  :position $ [] 100 100
                  :geometry $ {}
                    :attributes $ []
                      {} (:id |aVertexPosition) (:size 2)
                        :buffer $ [] -400 -400 400 -400 400 400 -400 400
                      {} (:id |aUvs) (:size 2)
                        :buffer $ [] -1 -1 1 -1 1 1 -1 1
                    :index $ [] 0 1 2 0 3 2
                  :shader $ {}
                    :vertex-source $ inline-shader |hyper-grid.vert
                    :fragment-source $ inline-shader |hyper-grid.frag
                  :draw-mode :triangles
                  :uniforms $ js-cast
                    js-object
                      :scale $ :scale state
                      :shift $ calcit.js/js-array & shift
                    , 'phlox.schema/PhloxHostObject
                comp-drag-point (>> states :shift)
                  {} (:position shift) (:unit 0.01) (:radius 6)
                    :fill $ hslx 200 100 60
                    ; :color $ hslx 0 90 100
                    :alpha 1
                    :hide-text? true
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      match (phlox.util/val->numbers position)
                        (:some pts)
                          d! cursor $ schema/drawing-state->map $ assoc state :shift pts
                        (:none) &unit
                comp-slider (>> states :scale)
                  {} (:title |scale) (:unit 0.01) (:min 0.5) (:max 4)
                    :position $ [] 160 -360
                    :fill $ hslx 50 90 70
                    :color $ hslx 200 90 30
                    :value $ :scale state
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      match (phlox.util/val->number value)
                        (:some v)
                          d! cursor $ schema/drawing-state->map $ assoc state :scale v
                        (:none) &unit
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.hyper-grid
          :require
            phlox.core :refer $ mesh group >> hslx
            app.config :refer $ inline-shader
            app.schema :as schema
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
    'app.comp.isohypse $ %{} 'FileEntry
      :defs $ {}
        'comp-isohypse $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-isohypse (states)
            let
                state $ schema/normalize-NState $ get states :data
              mesh $ {}
                :position $ [] 100 100
                :geometry $ {}
                  :attributes $ []
                    {} (:id |aVertexPosition) (:size 2)
                      :buffer $ [] -400 -400 400 -400 400 400 -400 400
                    {} (:id |aUvs) (:size 2)
                      :buffer $ [] -1 -1 1 -1 1 1 -1 1
                  :index $ [] 0 1 2 0 3 2
                :shader $ {}
                  :vertex-source $ inline-shader |isohypse.vert
                  :fragment-source $ inline-shader |isohypse.frag
                :draw-mode :triangles
                :uniforms $ js-cast
                  js-object $ :n $ :n state
                  quote phlox.schema/PhloxHostObject
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-wind-ring $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-wind-ring (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ schema/normalize-WindState $ get states :data
              mesh $ {}
                :position $ [] 100 100
                :geometry $ {}
                  :attributes $ []
                    {} (:id |aVertexPosition) (:size 2)
                      :buffer $ [] -400 -400 400 -400 400 400 -400 400
                    {} (:id |aUvs) (:size 2)
                      :buffer $ [] -1 -1 1 -1 1 1 -1 1
                  :index $ [] 0 1 2 0 3 2
                :shader $ {}
                  :vertex-source $ inline-shader |wind-ring.vert
                  :fragment-source $ inline-shader |wind-ring.frag
                :draw-mode :triangles
                :uniforms $ js-cast
                  js-object $ :uTime $ /
                    decode-map-as (js/performance.now) 'Number
                    , 1000
                  , 'phlox.schema/PhloxHostObject
                :on $ {} $ :pointermove
                  phlox.core/on-fn $ fn (e d!)
                    d! cursor $ schema/drawing-state->map $ assoc state :t
                      inc $ :t state
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.isohypse
          :require
            phlox.core :refer $ mesh
            app.config :refer $ inline-shader
            app.schema :as schema
    'app.comp.kaleidoscope $ %{} 'FileEntry
      :defs $ {} $ 'comp-kaleidoscope
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-kaleidoscope (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ schema/normalize-KaleidoState $ get states :data
                shift $ :shift state
              group ({})
                mesh $ {}
                  :position $ [] 100 100
                  :geometry $ {}
                    :attributes $ []
                      {} (:id |aVertexPosition) (:size 2)
                        :buffer $ [] -400 -400 400 -400 400 400 -400 400
                      {} (:id |aUvs) (:size 2)
                        :buffer $ [] -1 -1 1 -1 1 1 -1 1
                    :index $ [] 0 1 2 0 3 2
                  :shader $ {}
                    :vertex-source $ inline-shader |kaleidoscope.vert
                    :fragment-source $ inline-shader |kaleidoscope.frag
                  :draw-mode :triangles
                  :uniforms $ js-cast
                    js-object
                      :n $ :n state
                      :shift $ calcit.js/js-array
                        * 0.01 $ .unwrap $ nth shift 0
                        * 0.01 $ .unwrap $ nth shift 1
                      :colorTexture $
                        js-cast imageTexture $ Fn $ -> (JsNullish JsObject)
                      :scale $ :scale state
                      :parts $ :parts state
                      :radius $ :radius state
                    , 'phlox.schema/PhloxHostObject
                comp-drag-point (>> states :p3)
                  {} (:position shift) (:unit 1.0) (:radius 6)
                    :fill $ hslx 0 90 100
                    ; :color $ hslx 0 90 100
                    :alpha 1
                    :hide-text? true
                    :on-change $ phlox.core/on-fn $ fn (position d!)
                      match (phlox.util/val->numbers position)
                        (:some pts)
                          d! cursor $ schema/drawing-state->map $ assoc state :shift pts
                        (:none) &unit
                comp-slider (>> states :scale)
                  {} (:title |scale) (:unit 0.01) (:min 0.001) (:max 2.0)
                    :position $ [] 20 -360
                    :fill $ hslx 50 90 70
                    :color $ hslx 200 90 30
                    :value $ :scale state
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      match (phlox.util/val->number value)
                        (:some v)
                          d! cursor $ schema/drawing-state->map $ assoc state :scale v
                        (:none) &unit
                comp-slider (>> states :parts)
                  {} (:title |parts) (:unit 0.01) (:min 1.99) (:max 12)
                    :position $ [] 160 -360
                    :fill $ hslx 50 90 70
                    :color $ hslx 200 90 30
                    :value $ :parts state
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      match (phlox.util/val->number value)
                        (:some v)
                          d! cursor $ schema/drawing-state->map $ assoc state :parts v
                        (:none) &unit
                comp-slider (>> states :radius)
                  {} (:title |radius) (:unit 0.01) (:min 0.1) (:max 0.9)
                    :position $ [] 300 -360
                    :fill $ hslx 50 90 70
                    :color $ hslx 200 90 30
                    :value $ :radius state
                    :on-change $ phlox.core/on-fn $ fn (value d!)
                      match (phlox.util/val->number value)
                        (:some v)
                          d! cursor $ schema/drawing-state->map $ assoc state :radius v
                        (:none) &unit
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.kaleidoscope
          :require
            phlox.core :refer $ mesh group >> hslx
            app.config :refer $ inline-shader
            app.schema :as schema
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            |../assets/browser.mjs :refer $ imageTexture
    'app.comp.moon-demo $ %{} 'FileEntry
      :defs $ {} $ 'comp-moon-demo
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-moon-demo (states)
            let
                state $ schema/normalize-NState $ get states :data
              mesh $ {}
                :position $ [] 100 100
                :geometry $ {}
                  :attributes $ []
                    {} (:id |aVertexPosition) (:size 2)
                      :buffer $ [] -400 -400 400 -400 400 400 -400 400
                    {} (:id |aUvs) (:size 2)
                      :buffer $ [] -1 -1 1 -1 1 1 -1 1
                  :index $ [] 0 1 2 0 3 2
                :shader $ {}
                  :vertex-source $ inline-shader |moon.vert
                  :fragment-source $ inline-shader |moon.frag
                :draw-mode :triangles
                :uniforms $ js-cast
                  js-object $ :n $ :n state
                  quote phlox.schema/PhloxHostObject
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :js-ffi)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.moon-demo
          :require
            phlox.core :refer $ mesh
            app.config :refer $ inline-shader
            app.schema :as schema
    'app.comp.star-trail $ %{} 'FileEntry
      :defs $ {}
        'comp-star-link $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-star-link () (; "|stars however in 2D space")
            mesh $ {}
              :position $ [] 100 100
              :geometry $ {}
                :attributes $ []
                  {} (:id |aVertexPosition) (:size 2)
                    :buffer $ [] -400 -400 400 -400 400 400 -400 400
                  {} (:id |aUvs) (:size 2)
                    :buffer $ [] -1 -1 1 -1 1 1 -1 1
                :index $ [] 0 1 2 0 3 2
              :shader $ {}
                :vertex-source $ inline-shader |star-link.vert
                :fragment-source $ inline-shader |star-link.frag
              :draw-mode :triangles
              :uniforms $ js-cast (js-object) (quote phlox.schema/PhloxHostObject)
          :examples $ []
          :schema $ quote $ Fn (-> phlox.schema/PhloxElement) (:features :js-ffi)
        'comp-star-trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-star-trail (states)
            let
                cursor $ phlox.util/prop-cursor states
                state $ schema/normalize-TimeState $ get states :data
              mesh $ {}
                :position $ [] 100 100
                :geometry $ {}
                  :attributes $ []
                    {} (:id |aVertexPosition) (:size 2)
                      :buffer $ [] -400 -400 400 -400 400 400 -400 400
                    {} (:id |aUvs) (:size 2)
                      :buffer $ [] -1 -1 1 -1 1 1 -1 1
                  :index $ [] 0 1 2 0 3 2
                :shader $ {}
                  :vertex-source $ inline-shader |star-trail.vert
                  :fragment-source $ inline-shader |star-trail.frag
                :draw-mode :triangles
                :uniforms $ js-cast
                  js-object $ :uTime $ /
                    decode-map-as (js/performance.now) 'Number
                    , 1000
                  , 'phlox.schema/PhloxHostObject
                :on $ {} $ :pointermove
                  phlox.core/on-fn $ fn (e d!)
                    d! cursor $ schema/drawing-state->map $ assoc state :t
                      inc $ :t state
          :examples $ []
          :schema $ quote $ Fn (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.star-trail
          :require
            phlox.core :refer $ mesh
            app.config :refer $ inline-shader
            app.schema :as schema
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'inline-shader $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro inline-shader (name)
            read-file $ str |shaders/ name
          :examples $ []
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
            :capabilities :fs-read
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css)
              :cdn-url |https://cos-sh.tiye.me/Phlox-GL/shader-kneading/
              :title |Phlox
              :icon |http://cdn.tiye.me/logo/quamolit.png
              :storage-key |phlox
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :state)
        'dispatch-phlox! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-phlox! (op)
            match op
              (:states cursor data-opt)
                match data-opt
                  (:some data)
                    match (phlox.util/val->map data)
                      (:some m)
                        dispatch! $ schema/WidgetOp :states cursor m
                      (:none) &unit
                  (:none) &unit
              (:op op-tag data-opt)
                match op-tag
                  :tab $ match data-opt
                    (:some raw-tab)
                      match (phlox.util/val->tag raw-tab)
                        (:some tab)
                          dispatch! $ schema/NavigationOp :tab tab
                        (:none) (raise |Expected-tab-tag)
                    (:none) (raise |Missing-tab-tag)
                  _ $ raise $ str "|Unknown-operation: " op-tag
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            if dev? $ calcit.js/load-console-formatter!
            let
                init-image! $ js-cast initializeImageInput $ Fn Bool
                  Fn (-> Unit) (:features :io :js-ffi :state)
                  -> Unit
                on-fonts-ready! $ js-cast whenFontsReady $ Fn
                  Fn (-> Unit) (:features :io :js-ffi :state)
                  -> Unit
              init-image!
                = |input $ .unwrap-or (get-env |image) |builtin
                fn () $ render-app!
              on-fonts-ready! $ fn () $ render-app!
            add-watch! *store :change $ fn (store prev) (render-app!)
            when mobile? $ render-control!
            start-control-loop! 8 on-control-event
            println "|App Started"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-phlox-caches!) (remove-watch! *store :change)
                add-watch! *store :change $ fn (store prev) (render-app!)
                render-app!
                when mobile? $ replace-control-loop! 8 on-control-event
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit)
                  hud-ok! |ok~ |Ok
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit)
                hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store) dispatch-phlox! $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            phlox.core :refer $ render! clear-phlox-caches! on-control-event
            app.comp.container :refer $ comp-container
            app.schema :as schema
            phlox.config :refer $ dev? mobile?
            app.updater :refer $ updater
            |../assets/browser.mjs :refer $ whenFontsReady initializeImageInput
            |./calcit.build-errors :default build-errors
            |bottom-tip :default hud!
            touch-control.core :refer $ render-control! start-control-loop! replace-control-loop!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'DrawingOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum DrawingOp
            :set-drawing (List phlox.schema/PhloxChildKey) app.schema/DrawingState
          :examples $ []
          :schema $ quote EnumDef
        'DrawingState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion DrawingState HyperState KaleidoState TimeState WindState
          :examples $ []
          :schema $ quote UnionDef
        'HyperState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct HyperState (:scale Number)
            :shift $ List Number
          :examples $ []
          :schema $ quote StructDef
        'KaleidoState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct KaleidoState (:n Number)
            :shift $ List Number
            :scale Number
            :parts Number
            :radius Number
          :examples $ []
          :schema $ quote StructDef
        'NState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct NState (:n Number)
          :examples $ []
          :schema $ quote StructDef
        'NavigationOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum NavigationOp (:tab Tag)
          :examples $ []
          :schema $ quote EnumDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion Op NavigationOp WidgetOp DrawingOp
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:tab Tag)
            :states $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
          :examples $ []
          :schema $ quote StructDef
        'TimeState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct TimeState (:t Number)
          :examples $ []
          :schema $ quote StructDef
        'WidgetOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum WidgetOp
            :states (List phlox.schema/PhloxChildKey) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue)
          :examples $ []
          :schema $ quote EnumDef
        'WindState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct WindState (:n Number) (:t Number)
          :examples $ []
          :schema $ quote StructDef
        'drawing-state->map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn drawing-state->map (state)
            match state
              (HyperState s)
                assert-type
                  {}
                    :scale $ :scale s
                    :shift $ :shift s
                  Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
              (KaleidoState s)
                assert-type
                  {}
                    :n $ :n s
                    :shift $ :shift s
                    :scale $ :scale s
                    :parts $ :parts s
                    :radius $ :radius s
                  Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
              (TimeState s)
                assert-type
                  {} $ :t $ :t s
                  Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
              (WindState s)
                assert-type
                  {}
                    :n $ :n s
                    :t $ :t s
                  Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
          :examples $ []
          :schema $ quote $ Fn DrawingState
            -> $ Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue
        'normalize-HyperState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-HyperState (data-opt)
            match data-opt
              (:none)
                HyperState :scale 1 :shift $ [] 100 0
              (:some data)
                match data
                  (Map m)
                    let
                        scale $ phlox.util/prop-number-or m :scale 1
                        shift $ phlox.util/prop-numbers-or m :shift $ [] 100 0
                      HyperState :scale scale :shift shift
                  _ $ raise |Unexpected-HyperState
          :examples $ []
          :schema $ quote $ Fn (Option phlox.schema/PhloxPropValue) (-> HyperState)
        'normalize-KaleidoState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-KaleidoState (data-opt)
            match data-opt
              (:none)
                KaleidoState :n 1 :shift ([] 0 0) :scale 1 :parts 1.99 :radius 0.8
              (:some data)
                match data
                  (Map m)
                    let
                        n $ phlox.util/prop-number-or m :n 1
                        shift $ phlox.util/prop-numbers-or m :shift $ [] 0 0
                        scale $ phlox.util/prop-number-or m :scale 1
                        parts $ phlox.util/prop-number-or m :parts 1.99
                        radius $ phlox.util/prop-number-or m :radius 0.8
                      KaleidoState :n n :shift shift :scale scale :parts parts :radius radius
                  _ $ raise |Unexpected-KaleidoState
          :examples $ []
          :schema $ quote $ Fn (Option phlox.schema/PhloxPropValue) (-> KaleidoState)
        'normalize-NState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-NState (data-opt)
            match data-opt
              (:none) (NState :n 1)
              (:some data)
                match data
                  (Map m)
                    NState :n $ phlox.util/prop-number-or m :n 1
                  _ $ raise |Unexpected-NState
          :examples $ []
          :schema $ quote $ Fn (Option phlox.schema/PhloxPropValue) (-> NState)
        'normalize-TimeState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-TimeState (data-opt)
            match data-opt
              (:none) (TimeState :t 0)
              (:some data)
                match data
                  (Map m)
                    TimeState :t $ phlox.util/prop-number-or m :t 0
                  _ $ raise |Unexpected-TimeState
          :examples $ []
          :schema $ quote $ Fn (Option phlox.schema/PhloxPropValue) (-> TimeState)
        'normalize-WindState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-WindState (data-opt)
            match data-opt
              (:none) (WindState :n 1 :t 0)
              (:some data)
                match data
                  (Map m)
                    let
                        n $ phlox.util/prop-number-or m :n 1
                        t $ phlox.util/prop-number-or m :t 0
                      WindState :n n :t t
                  _ $ raise |Unexpected-WindState
          :examples $ []
          :schema $ quote $ Fn (Option phlox.schema/PhloxPropValue) (-> WindState)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :tab :kaleidoscope :states $ {}
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'update-widget $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn update-widget (store cursor state)
            &struct:assoc store :states $ phlox.cursor/assoc-state-path (:states store) (conj cursor :data) state
          :examples $ []
          :schema $ quote $ Fn app.schema/Store (List phlox.schema/PhloxChildKey) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue) (-> app.schema/Store)
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op)
            match op
              (app.schema/NavigationOp navigation)
                match navigation $
                  :tab tab
                  &struct:assoc store :tab tab
              (app.schema/WidgetOp widget)
                match widget $
                  :states cursor state
                  update-widget store cursor state
              (app.schema/DrawingOp drawing)
                match drawing $
                  :set-drawing cursor state
                  update-widget store cursor $ app.schema/drawing-state->map state
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op (-> app.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |routes-tab-and-controls)
            :code $ quote $ let
                initial $ &struct:assoc app.schema/store :tab :moon
                changed $ updater initial $ app.schema/WidgetOp :states ([] :kaleidoscope)
                  {} $ :scale 1.2
                drawing $ app.schema/KaleidoState :n 1 :shift ([] 0 0) :scale 1.6 :parts 3 :radius 1
                drawn $ updater changed $ app.schema/DrawingOp :set-drawing ([] :kaleidoscope) drawing
                nested $ updater drawn $ app.schema/WidgetOp :states ([] :kaleidoscope :spin 0)
                  {} $ :dragging? true
                render-branch $ phlox.core/>> (:states nested) :kaleidoscope
                nested-branch $ .unwrap $ phlox.util/prop-map (:states nested) :kaleidoscope
                spin-branch $ .unwrap $ phlox.util/prop-map nested-branch :spin
                child-branch $ .unwrap $ phlox.util/prop-map spin-branch 0
                changed-branch $ .unwrap $ phlox.util/prop-map (:states changed) :kaleidoscope
                drawn-branch $ .unwrap $ phlox.util/prop-map (:states drawn) :kaleidoscope
              assert= (Some 1.2)
                phlox.util/prop-number
                  .unwrap $ phlox.util/prop-map changed-branch :data
                  , :scale
              assert= :hyper-grid $ :tab $ updater changed (app.schema/NavigationOp :tab :hyper-grid)
              assert= drawing $ app.schema/normalize-KaleidoState $ get drawn-branch :data
              assert= drawing $ app.schema/normalize-KaleidoState $ get nested-branch :data
              assert= (Some true)
                phlox.util/prop-bool
                  .unwrap $ phlox.util/prop-map child-branch :data
                  , :dragging?
              assert= ([] :kaleidoscope) (phlox.util/prop-cursor render-branch)
              assert= drawing $ app.schema/normalize-KaleidoState $ get render-branch :data
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater

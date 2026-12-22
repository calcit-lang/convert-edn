
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :node)
      :modules $ []
  :files $ {} $ 'app.main
    %{} 'FileEntry
      :defs $ {}
        'convert-edn-text $ %{} 'CodeEntry
          :code $ quote $ defn convert-edn-text (source) source
          :ffi $ {} (:target :node)
            :js $ {} (:file |js-ffi-assets/convert-edn.js)
              :modules $ {} (:jsedn |jsedn) (:procs |@calcit/procs)
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'convert-file! $ %{} 'CodeEntry
          :code $ quote $ defn convert-file! ()
            let
                source $ decode-map-as (fs/readFileSync |data/source.edn |utf8) 'String
                content $ convert-edn-text source
              fs/writeFileSync |data/target.cirru content
            println |Finished
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (echo "|Run app") (convert-file!)
          :schema $ quote $ Fn (-> Unit) (:features :io)
          :tests $ [] $ %{} 'TestEntry (:name |test-add)
            :code $ quote $ is= 2 (+ 1 1)
            :tags $ #{} :unit
        'on-error $ %{} 'CodeEntry
          :code $ quote $ defn on-error (message) (; draw-error-message message) &unit
          :schema $ quote $ Fn String (-> Unit)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (convert-file!) (echo |Reloaded.) &unit
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require (|fs :as fs)
          calcit.test :refer $ is=

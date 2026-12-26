(defsystem "conversation-backend-sql"
  :version "0.1.1"
  :description "sql-protocol session store for conversation-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("conversation-protocol" "sql-protocol")
  :properties (:cl-repo
               (:ci (:with ("sql-backend-sqlite3"))))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "schema")
               (:file "store"))
  :in-order-to ((test-op (test-op "conversation-backend-sql/tests"))))

(defsystem "conversation-backend-sql/tests"
  :depends-on ("conversation-backend-sql" (:version "json-backend-jzon" "0.13.3") (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "store-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))

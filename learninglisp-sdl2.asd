(defsystem "learninglisp-sdl2"
  :description "Learning journey about Common Lisp and SDL2 bindings for it"
  :version "0.0.6"
  :author "Arif D. B. R. <arifdbr@gmail.com>"
  :license "GPL 3"
  :depends-on ("sdl2" "cl-opengl")
  :components ((:file "01-barebones")
               (:file "02-whitescreen")
               (:file "03-wait-quit")
               (:file "04-line")
               (:file "05-square")
               (:file "06-keyb-in")
               (:file "07-move-square")
               (:file "08-polygon")
               ))


(defpackage :01-barebones
  (:use :cl))

(in-package :01-barebones)

(require :sdl2)

(defun run ()
  (sdl2:with-init (:everything)
    (sdl2:with-window (window :title "barebones")
      (sleep 2))))

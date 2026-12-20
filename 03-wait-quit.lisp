
(defpackage :03-wait-quit
  (:use :cl))

(in-package :03-wait-quit)

(require :sdl2)

(defun core-loop ()
  (sdl2:with-event-loop (:method :poll)
    (:quit () t)))

(defun run ()
  (sdl2:with-init (:everything) ;; And the kitchen sink
    (sdl2:with-window (window :title "03 exit e")
      (core-loop))))

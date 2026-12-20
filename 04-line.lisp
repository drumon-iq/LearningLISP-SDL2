
(defpackage :04-line
  (:use :cl))

(in-package :04-line)

(require :sdl2)

(defun clear-background (renderer)
  (sdl2:set-render-draw-color renderer #xFF #xFF #xFF #xFF)
  (sdl2:render-clear renderer))

(defun draw-line (renderer)
  (sdl2:set-render-draw-color renderer #x00 #x00 #x00 #x00)
  (sdl2:render-draw-line renderer 0 100 800 100))

(defun core-loop (renderer)
  (sdl2:with-event-loop (:method :poll)
    (:idle ()
           (clear-background renderer)
           (draw-line renderer)
           (sdl2:render-present renderer))
    (:quit () t)))

(defun run ()
  (sdl2:with-init (:everything)
    (sdl2:with-window (window :title "04 line")
      (sdl2:with-renderer (renderer window)
        (core-loop renderer)))))

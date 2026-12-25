(defpackage :08-polygon
  (:use :cl :sdl2)
  (:export #:run))

(in-package :08-polygon)

(defparameter *white* (list 255 255 255))

(defmacro with-loop-idle (&body body)
  `(sdl2:with-init (:everything)
     (sdl2:with-window (window
                        :title "08 Polygon"
                        :w 640
                        :h 480)
       (sdl2:with-renderer (renderer window)
         (sdl2:with-event-loop (:method :poll)
           (:quit () t)
           (:idle () ,@body))))))

(defun fill-background (renderer color)
  (eval `(sdl2:set-render-draw-color ,renderer ,@color 255))
  (sdl2:render-clear renderer))

(defun main (renderer)
  (fill-background renderer *white*)
  (sdl2:render-present renderer))

(defun run ()
  (with-loop-idle
      (main renderer)))

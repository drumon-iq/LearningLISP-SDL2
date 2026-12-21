
(defpackage :05-shapes
  (:use :cl)
  (:export #:run))

(in-package :05-shapes)

(require :sdl2)

(defmacro with-renderer-loop ((&key (title "05 Shapes")
                                 (window-w 640)
                                 (window-h 480))
                              &body body)
  `(sdl2:with-init (:everything)
     (sdl2:with-window (window
                        :title ,title
                        :w ,window-w
                        :h ,window-h)
       (sdl2:with-renderer (renderer window)
         (sdl2:with-event-loop (:method :poll)
           (:idle ()
                  (progn ,@body))
           (:quit () t))))))

(defun clear-background (renderer)
  (sdl2:set-render-draw-color renderer 255 255 255 255)
  (sdl2:render-clear renderer))

(defun draw-rect (renderer)
  (sdl2:with-rects ((fill-rect (- (/ 640 2) 100) (- (/ 480 2) 100) 200 200))
    (sdl2:set-render-draw-color renderer 255 0 0 255)
    (sdl2:render-fill-rect renderer fill-rect)))

(defun update-renderer (renderer)
  (sdl2:render-present renderer))

(defun main (renderer window)
    (clear-background renderer)
    (draw-rect renderer)
    (update-renderer renderer))

(defun run()
  (with-renderer-loop ()
    (main renderer window)))

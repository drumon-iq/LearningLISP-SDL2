(defpackage :08-polygon
  (:use :cl)
  (:export #:run))

(in-package :08-polygon)

(defmacro with-loop-idle (&body body)
  `(sdl2:with-init (:everything)
     (sdl2:with-window (window
                        :title "08 Polygon"
                        :w 640
                        :h 480
                        :flags '(:resizable :shown :opengl))
       (sdl2:with-gl-context (gl-context window)
         (sdl2:gl-make-current window gl-context)
         (gl:viewport 0 0 800 600)
         (gl:matrix-mode :projection)
         (gl:ortho -2 2 -2 2 -2 2)
         (gl:matrix-mode :modelview)
         (gl:load-identity)
         (gl:clear-color 0.0 0.0 1.0 1.0)
         (gl:clear :color-buffer)
         (sdl2:with-event-loop (:method :poll)
           (:quit () t)
           (:idle () ,@body))))))

(defun main (window)
  (gl:clear :color-buffer)
  (gl:begin :triangles)
  (gl:color 1.0 0.0 0.0)
  (gl:vertex 0.0 1.0)
  (gl:vertex -1.0 1.0)
  (gl:vertex 1.0 -1.0)
  (gl:end)
  (gl:begin :triangles)
  (gl:color 0.0 1.0 0.0)
  (gl:vertex -1.0 1.0)
  (gl:vertex -1.0 -1.0)
  (gl:vertex 1.0 -1.0)
  (gl:end)
  (gl:flush)
  (sdl2:gl-swap-window window)
  )

(defun run ()
  (with-loop-idle
      (main window)))

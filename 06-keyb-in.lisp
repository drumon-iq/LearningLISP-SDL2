(defpackage :06-keyb-in
  (:use :cl :sdl2)
  (:export #:run))

(in-package :06-keyb-in)

(defparameter *white* (list 255 255 255))

(defmacro 06-loop ((&key (title "06 Keyboard Input")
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
           (:idle () (progn ,@body))
           (:keydown (:keysym keysym) (format t "Key: ~A~%" (sdl2:scancode keysym)))
           (:quit () t))))))

(defun fill-background (renderer color)
  (eval `(sdl2:set-render-draw-color ,renderer ,@color 255))
  (sdl2:render-clear renderer))

(defun update-renderer (renderer)
  (sdl2:render-present renderer))

(defun main (renderer)
  (fill-background renderer *white*)
  (update-renderer renderer))

(defun run ()
  (06-loop ()
    (main renderer)))

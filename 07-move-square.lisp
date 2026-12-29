(defpackage :07-move-square
  (:use :cl :sdl2)
  (:export #:run))

(in-package :07-move-square)

(defparameter *white* (list 255 255 255))
(defparameter *red* (list 255 0 0))
(defparameter *my-rectangle* (list :x (- (/ 640 2) 100)
                                   :y (- (/ 480 2) 100)
                                   :w 200
                                   :h 200))

(defun event-key (keysym)
  (let ((x (getf *my-rectangle* :x))
        (y (getf *my-rectangle* :y)))
    (case keysym
      (:SCANCODE-W (setf (getf *my-rectangle* :y) (- y 10)))
      (:SCANCODE-S (setf (getf *my-rectangle* :y) (+ y 10)))
      (:SCANCODE-A (setf (getf *my-rectangle* :x) (- x 10)))
      (:SCANCODE-D (setf (getf *my-rectangle* :x) (+ x 10)))
      (t nil))))

(defmacro with-loop-idle (&body body)
  `(sdl2:with-init (:everything)
     (sdl2:with-window (window
                        :title "07 Move Square"
                        :w 640
                        :h 480
                        :flags '(:resizable))
       (sdl2:with-renderer (renderer window)
         (sdl2:with-event-loop (:method :poll)
           (:quit () t)
           (:idle () ,@body)
           (:keydown (:keysym keysym)
                     (event-key (sdl2:scancode keysym))))))))

(defun fill-background (renderer color)
  (eval `(sdl2:set-render-draw-color ,renderer ,@color 255))
  (sdl2:render-clear renderer))

(defun draw-my-rectangle (renderer color)
  (sdl2:with-rects ((fill-rect (getf *my-rectangle* :x)
                               (getf *my-rectangle* :y)
                               (getf *my-rectangle* :w)
                               (getf *my-rectangle* :h)))
    (eval `(sdl2:set-render-draw-color ,renderer ,@color 255))
    (sdl2:render-fill-rect renderer fill-rect)
    ))

(defun main (renderer)
  (fill-background renderer *white*)
  (draw-my-rectangle renderer *red*)
  (sdl2:render-present renderer))

(defun run ()
  (with-loop-idle
      (main renderer)))

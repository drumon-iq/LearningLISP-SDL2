
(require :sdl2)

(defun run ()
  (sdl2:with-init (:everything)
    (format t "Starting SDL2, inside the first with code block")
    (finish-output)
    (sdl2:with-window (window :title "barebones")
      (sleep 2))))

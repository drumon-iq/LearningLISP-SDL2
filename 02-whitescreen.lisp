
(defpackage :02-whitescreen
  (:use :cl))

(in-package :02-whitescreen)

(require :sdl2)

(defun run()
  (sdl2:with-init (:video)
    (sdl2:with-window (window :title "WhiteScreen")
      (let ((screen-surface (sdl2:get-window-surface window)))
	(sdl2:fill-rect screen-surface
			nil
		       (sdl2:map-rgb
			(sdl2:surface-format screen-surface)
			255 255 255))
	(sdl2:update-window window)
	(sleep 2)))))

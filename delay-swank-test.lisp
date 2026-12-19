
(defun hotswap ()
  (format t "hey~%")
  (finish-output))

(defun say-hello-call ()
  (loop repeat 10
	do (sleep 2)
	   (hotswap)))

(defun say-hello ()
  (loop repeat 10
	do (sleep 2)
	   (format t "hey")))

;; (loop repeat 10 do (sleep 2) (format t "he"))

;; Modified run-length encoding
(load "9.ss")
(define encode-modified
  (lambda (ls)
    (let ([pack-list (pack ls)])
      (map (lambda (e)
	     (let ([len (length e)])
	       (if (= len 1)
		   (car e)
		   (list len (car e)))))
	   pack-list))))

(display (encode-modified '(a a a a b c c a a d e e e e)))
(newline)

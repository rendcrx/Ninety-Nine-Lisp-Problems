;; Create a list containing all integers within a given range
(define range
  (lambda (s e)
    (define loop
      (lambda (r s e)
	(if (= s e)
	    (cons s r)
	    (loop (cons e r) s (- e 1)))))
    (cond [(= s e) (list e)]
	  [(> s e) (reverse (loop '() e s))]
	  [else (loop '() s e)])))

(display (range 4 9))
(newline)
(display (range 9 4))
(newline)

;; Extract a slice from a list
(define slice
  (lambda (ls i k)
    (define extrace-first-n
      (lambda (ls n)
	(let loop ([r '()]
		   [ls ls]
		   [n n])
	  (if (= n 0)
	      (reverse r)
	      (loop (cons (car ls) r) (cdr ls) (- n 1))))))
    (if (= i 1)
	(extrace-first-n ls k)
	(slice (cdr ls) (- i 1) (- k 1)))))

(display (slice '(a b c d e f g h i k) 3 7))
(newline)

;; Extract a given number of randomly selected elements from a list
(define rnd-select
  (lambda (ls n)
    (let ([l (length ls)])
      (let loop ([r '()]
		 [n n])
	(if (= n 0)
	    r
	    (let ([v (list-ref ls (random l))])
	      (loop (cons v r) (- n 1))))))))

(display (rnd-select '(a b c d e f g h) 3))
(newline)

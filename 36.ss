;; Determine the prime factors of a given positive integer(2)
(define prime-factors-mult
  (lambda (n)
    (let loop ([result '()]
	       [lastval #f]
	       [nums 0]
	       [curval 2]
	       [target n])
      (cond [(= curval target)
	     (cond [(= nums 0) (reverse (cons (list curval 1) result))]
		   [(= lastval curval) (reverse (cons (list curval (+ nums 1)) result))]
		   [else (reverse (cons (list curval 1) (cons (list lastval nums) result)))])]
	    [(= (modulo target curval) 0)
	     (cond [(= nums 0) (loop result curval 1 curval (/ target curval))]
		   [(= lastval curval) (loop result lastval (+ nums 1) curval (/ target curval))]
		   [else
		     (loop (cons (list lastval nums) result) curval 1 curval (/ target curval))])]
	    [else
	      (loop result lastval nums (+ curval 1) target)]))))

(display (prime-factors-mult 315))
(newline)

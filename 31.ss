;; Determine whether a given integer number is prime.
(define prime?
  (lambda (n)
    (cond [(not (integer? n)) #f]
	  [(< n 2) #f]
	  [(= n 2) #t]
	  [else
	    (let check ([pos 2]
			[end (truncate (/ n 2))])
	      (cond [(> pos end) #t]
		    [(integer? (/ n pos)) #f]
		    [else (check (+ pos 1) end)]))])))

(display (prime? 7))
(newline)

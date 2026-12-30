;; Determine the prime factors of a given positive integer.
(define prime-factors
  (lambda (n)
    (let loop ([result '()]
	       [curval 2]
	       [target n])
      (if (= curval target)
	  (reverse (cons curval result))
	  (if (= (modulo target curval) 0)
	      (loop (cons curval result) curval (/ target curval))
	      (loop result (+ curval 1) target))))))

(display (prime-factors 315))
(newline)

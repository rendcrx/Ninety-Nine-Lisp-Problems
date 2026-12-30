;; Determine whether two positive integer numbers are coprime.
(define coprime
  (lambda (n1 n2)
    (let ([result (let loop ([b (max n1 n2)]
			     [s (min n1 n2)])
		    (let ([result (modulo b s)])
		      (if (= result 0)
			  s
			  (loop s result))))])
      (= result 1))))

(display (coprime 35 64))
(newline)

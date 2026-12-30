;; Determine the greatest common divisor of two positive integer numbers.
(define gcd
  (lambda (n1 n2)
    (let loop ([bigger (max n1 n2)]
	       [smaller (min n1 n2)])
      (let ([result (modulo bigger smaller)])
	(if (= result 0)
	    smaller
	    (loop smaller result))))))

(display (gcd 36 63))
(newline)

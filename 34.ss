;; Calculate Euler's totient function phi(m)
(define totient-phi
  (lambda (n)
    (define coprime
      (lambda (n1 n2)
	(let ([result (let loop ([b (max n1 n2)]
				 [s (min n1 n2)])
			(let ([result (modulo b s)])
			  (if (= result 0)
			      s
			      (loop s result))))])
	  (= result 1))))
    (if (= n 1)
	1
	(let loop ([nums 0]
		   [cur 1])
	  (if (= cur n)
	      nums
	      (if (coprime cur n)
		  (loop (+ nums 1) (+ cur 1))
		  (loop nums (+ cur 1))))))))

(display (totient-phi 10))
(newline)

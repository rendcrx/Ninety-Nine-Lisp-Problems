;; Calculate Euler's totient function phi(m) (improved)
(load "36.ss")
(define totient-phi-improved
  (lambda (n)
    (let ([result (prime-factors-mult n)])
      (fold-left (lambda (n l)
		   (let ([left (car l)]
			 [right (cadr l)])
		     (* n (* (- left 1) (expt left (- right 1))))))
		 1
		 result))))


(display (totient-phi-improved 10))
(newline)

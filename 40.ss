;; Goldbach's conjecture
(load "31.ss")
(define goldbach
  (lambda (n)
    (let loop ([s 2]
	       [e (- n 2)])
      (if (and (prime? s) (prime? e))
	  (list s e)
	  (loop (+ s 1) (- n s 1))))))

(display (goldbach 28))
(newline)

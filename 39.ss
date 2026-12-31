;; A list of prime numbers
(load "31.ss")
(define prime-list
  (lambda (s e)
    (let loop ([s s]
	       [e e]
	       [result '()])
      (if (> s e)
	  (reverse result)
	  (if (prime? s)
	      (loop (+ s 1) e (cons s result))
	      (loop (+ s 1) e result))))))

(display (prime-list 1 10))
(newline)

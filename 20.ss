;; Remove the K'th element from a list
(define remove-at
  (lambda (ls n)
    (let loop ([left '()]
	       [n n]
	       [ls ls])
      (if (= n 1)
	  (append left (cdr ls))
	  (loop (cons (car ls) left) (- n 1) (cdr ls))))))

(display (remove-at '(a b c d) 2))
(newline)

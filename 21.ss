;; Insert an element at a given position into a list
(define insert-at
  (lambda (e ls n)
    (let loop ([left '()]
	       [n n]
	       [ls ls])
      (if (= n 1)
	  (append left (cons e ls))
	  (loop (cons (car ls) left) (- n 1) (cdr ls))))))

(display (insert-at 'alfa '(a b c d) 2))
(newline)

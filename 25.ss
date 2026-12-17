;; Generate a random permutation of the elements of a list
(define rnd-permu
  (lambda (ls)
    (define random-insert
      (lambda (ls e)
	(let loop ([pos (random (+ (length ls) 1))]
		   [left '()]
		   [right ls])
	  (if (= pos 0)
	      (append (reverse left) (cons e right))
	      (loop (- pos 1) (cons (car right) left) (cdr right))))))
    (let loop ([left '()]
	       [right ls])
      (if (null? right)
	  left
	  (loop (random-insert left (car right)) (cdr right))))))

(display (rnd-permu '(a b c d e f)))
(newline)

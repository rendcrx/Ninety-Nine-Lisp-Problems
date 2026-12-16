;; Find the number of elements of a list
(define find-number
  (lambda (ls)
    (if (null? ls)
	0
	(+ (find-number (cdr ls)) 1))))

(display (find-number '(1 2 3 4 5)))
(newline)

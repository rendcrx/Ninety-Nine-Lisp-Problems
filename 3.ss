;; Find the K'th element of a list
(define element-at
  (lambda (ls n)
    (if (= n 1)
	(car ls)
	(element-at (cdr ls) (- n 1)))))

(display (element-at '(a b c d e) 3))
(newline)

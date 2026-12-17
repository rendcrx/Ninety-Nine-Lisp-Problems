;; Split a list into two parts; the length of the first part is given
#|
(define split
  (lambda (ls n)
    (if (= n 0)
	(list '() ls)
	(let ([fst (car ls)]
	      [lst (cdr ls)])
	  (let ([res (split lst (- n 1))])
	    (list (cons fst (car res)) (cadr res)))))))
|#
(define split
  (lambda (ls n)
    (let loop ([ls ls]
	       [n n]
	       [left '()])
      (if (= n 0)
	  (list (reverse left) ls)
	  (loop (cdr ls) (- n 1) (cons (car ls) left))))))

(display (split '(a b c d e f g h i k) 3))
(newline)

;; Flatten a nested list structure
(define my-flatten
  (lambda (ls)
    (if (null? ls)
	ls
	(let ([fst (car ls)]
	      [lst (cdr ls)])
	  (let ([lst (my-flatten lst)])
	    (if (list? fst)
		(append (my-flatten fst) lst)
		(cons fst lst)))))))

(display (my-flatten '(a (b (c d) e))))
(newline)

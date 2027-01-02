;; Truth tables for logical expressions(2)
(load "46.ss")
(define table2
  (lambda (v1 v2 ls)
    (table v1 v2 (let loop ([ls ls])
	       (if (< (length ls) 3)
		   ls
		   (let ([1st (car ls)]
			 [2st (cadr ls)]
			 [3st (caddr ls)])
		     (let ([1st (if (list? 1st)
				    (loop 1st)
				    1st)]
			   [3st (if (list? 3st)
				    (loop 3st)
				    3st)])
		       (list 2st 1st 3st))))))))

(newline)
(table2 'A 'B '(A and (A or (not B))))

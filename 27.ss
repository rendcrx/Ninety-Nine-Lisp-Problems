;; Group the elements of a set into disjoint subsets
(define combinations
  (lambda (ls n)
    (cond [(= n 0) (list '())]
	  [(null? ls) '()]
	  [else (append (map (lambda (x)
			      (cons (car ls) x))
			     (combinations (cdr ls) (- n 1)))
			(combinations (cdr ls) n))])))
(define group3
  (lambda (ls)
    (apply append
	   (map (lambda (group1)
		  (let ([remaining1 (filter (lambda (x)
					      (not (memq x group1)))
					    ls)])
		    (map (lambda (group2)
			   (let ([remaining2 (filter (lambda (x)
						       (not (memq x group2)))
						     remaining1)])
			     (list group1 group2 remaining2)))
			 (combinations remaining1 3))))
		  (combinations ls 2)))))

(display (group3 '(aldo beat carla david evi flip gary hugo ida)))
(newline)
(display (length (group3 '(aldo beat carla david evi flip gary hugo ida))))
(newline)

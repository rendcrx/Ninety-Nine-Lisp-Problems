;; Group the elements of a set into disjoint subsets
(define group3
  (lambda (ls)
    (define enumerate
      (lambda (ls n)
	(cond [(= n 0) (list '())]
	      [(null? ls) '()]
	      [else (append (enumerate (cdr ls) n)
			    (map (lambda (e)
				   (cons (car ls) e))
				 (enumerate (cdr ls) (- n 1))))])))
    (apply append
	   (map (lambda (element2)
		  (map (lambda (element3)
			 (list element2 element3 (filter (lambda (e)
							   (and (not (memq e element2))
								(not (memq e element3))))
							 ls)))
		       (enumerate (filter (lambda (e)
					    (not (memq e element2)))
					  ls)
				  3)))
		(enumerate ls 2)))))

(display (group3 '(aldo beat carla david evi flip gary hugo ida)))
(newline)
(display (length (group3 '(aldo beat carla david evi flip gary hugo ida))))
(newline)

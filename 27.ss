;; Group the elements of a set into disjoint subsets
(define enumerate
  (lambda (ls n)
    (cond [(= n 0) (list '())]
	  [(null? ls) '()]
	  [else (append (enumerate (cdr ls) n)
			(map (lambda (e)
			       (cons (car ls) e))
			     (enumerate (cdr ls) (- n 1))))])))

(define group3
  (lambda (ls)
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

(define group
  (lambda (ls arg)
    (let ([g1 (car arg)]
	  [g2 (cadr arg)])
      (apply append
	     (map (lambda (e1)
		    (map (lambda (e2)
			   (list e1 e2 (filter (lambda (e)
						 (and (not (memq e e1))
						      (not (memq e e2))))
					       ls)))
			 (enumerate (filter (lambda (e)
					      (not (memq e e1)))
					    ls)
				    g2)))
		    (enumerate ls g1))))))

; (display (group3 '(aldo beat carla david evi flip gary hugo ida)))
; (newline)
(display (length (group3 '(aldo beat carla david evi flip gary hugo ida))))
(newline)

; (display (group '(aldo beat carla david evi flip gary hugo ida) '(2 2 5)))
; (newline)
(display (length (group '(aldo beat carla david evi flip gary hugo ida) '(2 2 5))))
(newline)

;; Pack consecutive duplicates of list elements into sublists
(define pack
  (lambda (ls)
    (if (null? ls)
	ls
	(if (null? (cdr ls))
	    (list ls)
	    (let ([fst (car ls)]
		  [lst (cdr ls)])
	      (let* ([pack-lst (pack lst)]
		     [prev (car pack-lst)]
		     [elem (car prev)])
		(if (eq? fst elem)
		    (cons (cons fst prev) (cdr pack-lst))
		    (cons (list fst) pack-lst))))))))

(display (pack '(a a a a b c c a a d e e e e)))
(newline)

;; Reverse a list
(define reverse-list
  (lambda (ls)
    (cond [(null? ls) ls]
	  [(null? (cdr ls)) ls]
	  [else
	    (let ([fst (car ls)]
		  [snd (cdr ls)])
	      (append (reverse-list snd) (list fst)))])))

(display (reverse-list '(1 2 3 4 5)))
(newline)

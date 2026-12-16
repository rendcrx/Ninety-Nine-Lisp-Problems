;; Find out whether a list is a palindrome
(define palindrome?
  (lambda (ls)
    (cond [(null? ls) #t]
	  [(null? (cdr ls)) #t]
	  [else
	    (letrec ([remove-last
		       (lambda (ls)
			 (if (> (length ls) 2)
			     (let-values ([fst (car ls)]
					  [(lste lstl) (remove-last (cdr ls))])
			       (values lste (cons (car fst) lstl)))
			     (values (cadr ls) (list (car ls)))))])
	      (let-values ([fst (car ls)]
			   [(lste lstl) (remove-last (cdr ls))])
		(and (eq? (car fst) lste)
		     (palindrome? lstl))))])))

(display (palindrome? '(x a m a x)))
(newline)

(display (palindrome? '(x t m a x)))
(newline)

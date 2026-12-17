;; Generate the combinations of K distinct objects chosen from the N elements of a list
(define combination
  (lambda (n ls)
    (cond [(= n 0) (list '())]
	  [(null? ls) '()]
	  [else (append (map (lambda (sub)
			       (cons (car ls) sub))
			     (combination (- n 1) (cdr ls)))
			(combination n (cdr ls)))])))

(display (combination 3 '(a b c d e f)))
(newline)

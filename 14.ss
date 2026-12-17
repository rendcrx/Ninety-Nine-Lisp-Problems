;; Duplicate the elements of a list
(define dupli
  (lambda (ls)
    (if (null? ls)
	'()
	(let loop ([pre (car ls)]
		   [lst (cdr ls)]
		   [res '()])
	  (let* ([val (list pre pre)]
		 [nxt (append val res)])
	    (if (null? lst)
		(reverse nxt)
		(loop (car lst) (cdr lst) nxt)))))))

(display (dupli '(a b c c d)))
(newline)

;; Eliminate consecutive duplicates of list elements
(define compress
  (lambda (ls)
    (if (< (length ls) 1)
	ls
	(let* ([fst (car ls)]
	       [lst (cdr ls)]
	       [compress-last (compress lst)])
	  (if (null? compress-last)
	      (cons fst compress-last)
	      (if (eq? fst (car compress-last))
		  compress-last
		  (cons fst compress-last)))))))

(display (compress '(a a a a b c c a a d e e e e)))
(newline)

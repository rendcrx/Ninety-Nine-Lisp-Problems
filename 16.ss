;; Drop every N'th element from a list
(define drop
  (lambda (ls n)
    (let loop ([l ls]
	       [r '()]
	       [c n])
      (if (null? l)
	  (reverse r)
	  (if (= c 1)
	      (loop (cdr l) r n)
	      (loop (cdr l) (cons (car l) r) (- c 1)))))))

(display (drop '(a b c d e f g h i k) 3))
(newline)

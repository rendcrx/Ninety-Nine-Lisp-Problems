;; Replicate the elements of a list a given number of times
(define repli
  (lambda (ls n)
    (define rep
      (lambda (v n)
	(if (= n 0)
	    '()
	    (cons v (rep v (- n 1))))))
    (let loop ([v (car ls)]
	       [l (cdr ls)]
	       [r '()])
      (let ([new-r (append (rep v n) r)])
	(if (null? l)
	    (reverse new-r)
	    (loop (car l) (cdr l) new-r))))))

(display (repli '(a b c) 3))
(newline)

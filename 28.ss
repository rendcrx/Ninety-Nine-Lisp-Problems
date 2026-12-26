;; Sorting a list of lists according to length of sublists

(define lsort
  (lambda (ls)
    (list-sort (lambda (a b)
		 (< (length a) (length b)))
	       ls)))

(define lfsort
  (lambda (ls)
    (define check
      (lambda (val)
	(let loop ([v val]
		   [f (car ls)]
		   [l (cdr ls)])
	(if (null? l)
	    (if (= (length v) (length f))
		1
		0)
	    (if (= (length f) (length val))
		(+ 1 (loop v (car l) (cdr l)))
		(loop v (car l) (cdr l)))))))
    (list-sort (lambda (a b)
		 (< (check a) (check b)))
	       ls)))

(display (lsort '((a b c) (d e) (f g h) (d e) (i j k l) (m n) (o))))
(newline)

(display (lfsort '((a b c) (d e) (f g h) (d e) (i j k l) (m n) (o))))
(newline)

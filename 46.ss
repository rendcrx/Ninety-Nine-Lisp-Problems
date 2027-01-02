;; Truth tables for logical expressions
(define and
  (lambda (n1 n2)
    (if n1
	(if n2
	    #t
	    #f)
	#f)))

(define or
  (lambda (n1 n2)
    (if n1
	#t
	(if n2
	    #t
	    #f))))

(define not
  (lambda (n)
    (if n
	#f
	#t)))

(define nand
  (lambda (n1 n2)
    (not (and n1 n2))))

(define nor
  (lambda (n1 n2)
    (not (or n1 n2))))

(define impl
  (lambda (n1 n2)
    (not (and n1 (not n2)))))

(define equ
  (lambda (n1 n2)
    (or (and n1 n2)
	(and (not n1) (not n2)))))

(define table
  (lambda (v1 v2 ls)
    (for-each (lambda (v)
		(let ([result (eval `(let ([,v1 ,(car v)]
					   [,v2 ,(cadr v)])
				       ,ls))])
		  (printf "~a ~a ~a\n" (car v) (cadr v) result)))
	      '((#t #t) (#t #f) (#f #t) (#f #f)))))

(table 'A 'B '(and A (or A B)))

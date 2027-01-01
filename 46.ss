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
      (let ([result (eval `(let ([,v1 #t]
				 [,v2 #t])
			     ,ls))])
	(printf "~a ~a ~a\n" v1 v2 result))))

(table 'A 'B '(and A (or A B)))
(newline)
		    

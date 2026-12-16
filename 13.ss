;; Run-length encoding of a list (direct solution)
#|
(define encode-direct
  (lambda (ls)
    (define last-element
      (lambda (ls)
       (if (= (length ls) 1)
	   (car ls)
	   (last-element (cdr ls)))))
    (define remove-last-element
      (lambda (ls)
	(if (= (length ls) 2)
	    (list (car ls))
	    (if (= (length ls) 1)
		'()
		(cons (car ls) (remove-last-element (cdr ls)))))))
    (if (null? ls)
	ls
	(let loop ([cur (list (car ls))]
		   [lst (cdr ls)])
	  (cond [(null? lst) cur]
		[else
		  (let ([fst (car lst)]
			[lst (cdr lst)]
			[curlst (last-element cur)]
			[curpre (remove-last-element cur)])
		    (if (pair? curlst)
			(let ([ele (cadr curlst)])
			  (if (eq? ele fst)
			      (loop (append curpre (list (list (+ (car curlst) 1) ele))) lst)
			      (loop (append cur (list fst)) lst)))
			(if (eq? curlst fst)
			    (loop (append curpre (list (list 2 fst))) lst)
			    (loop (append cur (list fst)) lst))))])))))
|#

(define encode-direct
  (lambda (ls)
    (define encoding-one
      (lambda (n e)
	(if (= n 1)
	    e
	    (list n e))))
    (if (null? ls)
	'()
	(let loop ([cur (car ls)]
		   [num 1]
		   [lst (cdr ls)]
		   [res '()])
	  (cond [(null? lst)
		 (reverse (cons (encoding-one num cur) res))]
		[(eq? (car lst) cur)
		 (loop cur (+ num 1) (cdr lst) res)]
		[else
		  (loop (car lst) 1 (cdr lst) (cons (encoding-one num cur) res))])))))

(display (encode-direct '(a a a a b c c a a d e e e e)))
(newline)

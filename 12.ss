;; Decode a run-length encoded list
(load "11.ss")
(define decode
  (lambda (ls)
    (let ([encode-list (encode-modified ls)])
      (if (null? encode-list)
	  '()
	  (let ([fst (car encode-list)]
		[lst (cdr encode-list)]
		[generate-repeat-list (lambda (e)
					(if (pair? e)
					    (let loop ([len (car e)]
						       [ele (cadr e)])
					      (if (= len 1)
						  (list ele)
						  (cons ele (loop (- len 1) ele))))
					    (list e)))])
	    (append (generate-repeat-list fst)
		    (decode lst)))))))

(display (decode '(a a a a b c c a a d e e e e)))
(newline)

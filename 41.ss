;; A list of Goldbach compositions
(load "40.ss")
(define goldbach-list
  (case-lambda
    [(s e) (let loop ([s s]
		      [e e])
	     (cond [(> s e) (void)]
		   [(= (modulo s 2) 1) (loop (+ s 1) e)]
		   [else
		     (let ([result (goldbach s)])
		       (begin
			 (printf "~a = ~a + ~a\n" s (car result) (cadr result))
			 (loop (+ s 1) e)))]))]
    [(s e n) (let loop ([s s]
			[e e]
			[t 0])
	       (cond [(> s e) (void)]
		     [(= (modulo s 2) 1) (loop (+ s 1) e t)]
		     [else
		       (let ([result (goldbach s)])
			 (when (< t n)
			   (begin
			     (set! t (+ t 1))
			     (printf "~a = ~a + ~a\n" s (car result) (cadr result))))
			 (loop (+ s 1) e t))]))]))

(goldbach-list 9 20)
(goldbach-list 9 2000 50)
(goldbach-list 9 2000)

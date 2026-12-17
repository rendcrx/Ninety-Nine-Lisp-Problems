;; Rotate a list N places to the left
(load "17.ss")
(define rotate
  (lambda (ls n)
    ; (define get-n
      ; (lambda (len n)
	; (cond [(> n len) (get-n len (- n len))]
	      ; [(>= n 0) n]
	      ; [else
		; (get-n len (+ len n))])))
    (let* ([left-len (modulo n (length ls))]
	   [res (split ls left-len)])
      (let ([left (car res)]
	    [right (cadr res)])
	(reverse (append (reverse left) (reverse right)))))))

(display (rotate '(a b c d e f g h) 3))
(newline)
(display (rotate '(a b c d e f g h) -2))
(newline)

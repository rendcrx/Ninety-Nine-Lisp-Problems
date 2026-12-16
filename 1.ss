;; Find the last box of a list
(define my-last
  (lambda (ls)
    (let ([fst (car ls)]
	  [snd (cdr ls)])
      (if (null? snd)
	  fst
	  (my-last snd)))))

(display (my-last '(a b c d)))
(newline)

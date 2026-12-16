;; find the last but one box of a list
(define my-but-last
  (lambda (ls)
    (let ([len (length ls)])
      (if (= len 2)
	  ls
	  (my-but-last (cdr ls))))))

(display (my-but-last '(a b c d)))
(newline)

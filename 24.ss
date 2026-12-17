;; Lotto: Draw N different random numbers from the set 1..M
(define lotto-select
  (lambda (n max)
    (define gen-rand
      (lambda ()
	(+ 1 (random max))))
    (let loop ([cache '()]
		[resul '()]
		[last n])
      (if (= last 0)
	  resul
	  (let retry ([v (gen-rand)])
	    (if (memq v cache)
		(retry (gen-rand))
		(loop (cons v cache) (cons v resul) (- last 1))))))))

(display (lotto-select 6 49))
(newline)

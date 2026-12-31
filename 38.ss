;; Compare the two methods of calculatign Euler's totient function
(load "34.ss")
(load "37.ss")

(time (totient-phi 10090))
(time (totient-phi-improved 10090))

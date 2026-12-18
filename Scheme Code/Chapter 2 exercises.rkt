#lang sicp

;Exercise 17(a)
(define (gcd a b)
  (if (= b 0)
      a
      (gcd b (modulo a b))))

(gcd 2424 772)

;Exercise 17(b)
(define (extgcd a b)
  (if (= b 0)
      (list a 1 0)
      (let* ((res (extgcd b (modulo a b)))
             (g (car res))
             (x (cadr res))
             (y (caddr res)))
        (list g y (- x (* (quotient a b) y))))))
;; Example usage:
;; (extgcd 30 18)  => (6 -1 2)   since 30(-1) + 18(2) = 6
(extgcd 285 255)
(extgcd 2424 772)
#lang sicp

;Exercise 17(a)
(define (gcd a b)
  (if (= b 0)
      a
      (gcd b (modulo a b))))

(gcd 2424 772)

;Exercise 17(b)
(define (extgcd a b)
  (define (extgcd-iter old-r r old-x x old-y y)
    (if (= r 0)
        (list old-r old-x old-y)
        (let ((q (quotient old-r r)))
          (extgcd-iter r (- old-r (* q r))
                x (- old-x (* q x))
                y (- old-y (* q y))))))
  (extgcd-iter a b 1 0 0 1))

;; Example usage:
;; (extgcd 30 18)  => (6 -1 2)   since 30(-1) + 18(2) = 6
(extgcd 285 255)
(extgcd 2424 772)
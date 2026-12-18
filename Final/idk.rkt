#lang tiny-lisp
(define (append A B)
  (cond [(empty? A)
         B]
        [else
         (cons (first A) (append (rest A) B))]
        ))

(define (flatten lst)
  (cond [(empty? lst)
         '()]
        [(list? (first lst))
         (append (flatten (first lst)) (flatten (rest lst)))]
        [else
         (cons (first lst) (flatten (rest lst)))]
        ))

;; ---------------------------------------
;; Insertion Sort
(define (insert x lst)
  (cond [(empty? lst)
         (list x)]
        [(< x (first lst))
         (cons x lst)]
        [else
         (cons (first lst) (insert x (rest lst)))]
        ))

(define (is l1 l2) ;; Building the list
  (cond [(empty? l1)
         l2]
        [else
         (is (rest l1) (insert (first l1) l2))]
        ))

(define (insertion-sort lst)
  (is lst '()))

;; yk what 
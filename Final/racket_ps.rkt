#lang tiny-lisp
;; RACKET PS
;; Q1:
(define (index-of-h x lst i)
  (cond [(empty? lst)
         -1]
        [(equal? x (first lst))
         i]
        [else
         (index-of-h x (rest lst) (+ i 1))]
        ))

(define (index-of x lst)
  (cond [(empty? lst)
         error "empty list"]
        [else
         (index-of-h x lst 0)]
        ))

;; Q2:
(define (my-subset-h? lst1 lst2 cursor)
  (cond [(empty? lst1)
         #t]
        [(empty? cursor)
         #f]
        [(equal? (first lst1) (first cursor))
         (my-subset-h? (rest lst1) lst2 lst2)
         ]
        [else ;; move the cursor through lst2
         (my-subset-h? lst1 lst2 (rest cursor))]
        ))

(define (my-subset? lst1 lst2)
  (my-subset-h? lst1 lst2 lst2))

;; Q3:
(define (append A B)
  (cond [(empty? A)
         B]
        [else
         (cons (first A) (append (rest A) B))]
        ))

;; another helper
(define (exists x lst)
  (cond [(empty? lst)
         #f]
        [(equal? x (first lst))
         #t]
        [else
         (exists x (rest lst))]
        ))

(define (my-remove-duplicates-h lst lst2)
  (cond [(empty? lst)
         lst2]
        [(exists (first lst) lst2) ;; exists
         (my-remove-duplicates-h (rest lst) lst2)]
        [else ;; dne
         (my-remove-duplicates-h (rest lst) (append lst2 (list (first lst))))]
        ))

(define (my-remove-duplicates lst)
  (my-remove-duplicates-h lst '()))

;; Q4:
(define (make-consed lst)
  (cond [(empty? lst)
         '()]
        [(list? (first lst))
         (append (list 'cons (make-consed (first lst))) (make-consed (rest lst)))]
        [else ;; keep going
         (list 'cons (first lst) (make-consed (rest lst)))]
        ))

;; Q5:
(define (my-map f lst)
  (cond [(empty? lst)
         '()]
        [else
         (cons (f (first lst)) (my-map f (rest lst)))]
        ))

(define (my-filter pred? lst)
  (cond [(empty? lst)
         '()]
        [(pred? (first lst))
         (cons (first lst) (my-filter pred? (rest lst)))]
        [else ;; not true
         (my-filter pred? (rest lst))]
        ))

(define (my-fold-right f init lst)
  (cond [(empty? lst)
         init]
        [else
         (f (first lst) (my-fold-right f init (rest lst)))]
        ))

;; Q6:
(define(my-filter2 pred? lst)
  (my-fold-right (lambda (x acc) (cond [(pred? x) (append (list x) acc)]
                                       [else acc]))
                 '()
                 lst))

;; Q7: =
;; idea is to treat a func as a series of funcs that each take 1 input.
;;
(define (curry2 f)
  (lambda (x)
    (lambda (y)
      (f x y))))

;; ex:
;; (define add5 ((curry2 +) 5))
;; > (add5 3)
;; 8

;; Q8:
;; a)
(define (I x)
  x)

(define (M x)
  (x x))

;; returns a function that takes a single input y, and for any value of y,
;; returns x. In other words, it returns a constant function that always returns x
(define (K x)
  (lambda (y) x))
  
(define (S x y z)
  ((x z) (y z)))

;; Q9:
(define (second lst)
  (first (rest lst)))

(define (third lst)
  (first (rest (rest lst))))

(define (calc expr)
  (cond [(and (equal? '/ (second expr)) (equal? 0 (third expr)))
         'error]
        [(equal? '/ (second expr))
         (/ (first expr) (third expr))]
        [(equal? '+ (second expr))
         (+ (first expr) (third expr))]
        [(equal? '- (second expr))
         (- (first expr) (third expr))]
        [(equal? '* (second expr))
         (* (first expr) (second expr))]
        ))

(define (evaluate lst)
  (cond [(list? lst)
         (calc (list (evaluate (first lst))
                     (second lst)
                     (evaluate (third lst))))]
        [else
         lst]
        ))

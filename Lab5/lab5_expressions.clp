(defrule expression-a
   (declare (salience 30))
   =>
   (printout t "a = " (+ (* (+ 3 4) (+ 5 6)) 7) crlf))

(defrule expression-b
   (declare (salience 20))
   =>
   (printout t "b = "
      (- (* 5 (+ 5 6 7)) (/ (+ (* 3 (/ 4 9)) 2) 8)) crlf))

(defrule expression-c
   (declare (salience 10))
   =>
   (printout t "c = "
      (- (+ (- 6 (/ (* 9 8) 3)) 4)
         (/ (* (- (- 8 2) 3) 6) 7)) crlf))

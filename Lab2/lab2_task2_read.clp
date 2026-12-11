(defrule read-element-A-3
   (array-element (array-name A) (index 3) (value ?v))
=>
   (printout t "A[3] = " ?v crlf))

(defrule read-element-A-5-default
   (array-info (name A) (default ?d))
   (not (array-element (array-name A) (index 5)))
=>
   (printout t "A[5] = " ?d " (default)" crlf))
(deftemplate parent-relation
   (slot relation)
   (slot child)
   (multislot parents))

(deftemplate family-role
   (slot name)
   (slot role))

(deftemplate gender
   (slot name)
   (slot sex))

(deffacts family-facts
   (parent-relation (relation father-of)  (child John) (parents Tom))
   (parent-relation (relation mother-of)  (child John) (parents Susan))
   (parent-relation (relation parents-of) (child John) (parents Tom Susan))
   (family-role (name Tom)   (role father))
   (family-role (name Susan) (role mother))
   (family-role (name John)  (role son))
   (gender (name Tom)   (sex male))
   (gender (name Susan) (sex female))
   (gender (name John)  (sex male)))

(defrule r1-father
   (declare (salience 90))
   (parent-relation (relation father-of) (child ?c) (parents ?p))
   =>
   (printout t "The father of " ?c " is " ?p "." crlf))

(defrule r2-mother
   (declare (salience 80))
   (parent-relation (relation mother-of) (child ?c) (parents ?p))
   =>
   (printout t "The mother of " ?c " is " ?p "." crlf))

(defrule r3-parents
   (declare (salience 70))
   (parent-relation (relation parents-of) (child ?c) (parents $?p))
   =>
   (printout t "The parents of " ?c " are "
            (nth$ 1 ?p) " and " (nth$ 2 ?p) "." crlf))

(defrule r4-tom-father
   (declare (salience 60))
   (family-role (name ?n) (role father))
   =>
   (printout t ?n " is a father." crlf))

(defrule r5-susan-mother
   (declare (salience 50))
   (family-role (name ?n) (role mother))
   =>
   (printout t ?n " is a mother." crlf))

(defrule r6-john-son
   (declare (salience 40))
   (family-role (name ?n) (role son))
   =>
   (printout t ?n " is a son." crlf))

(defrule r7-tom-male
   (declare (salience 30))
   (gender (name Tom) (sex male))
   =>
   (printout t "Tom is a male." crlf))

(defrule r8-susan-female
   (declare (salience 20))
   (gender (name Susan) (sex female))
   =>
   (printout t "Susan is a female." crlf))

(defrule r9-john-male
   (declare (salience 10))
   (gender (name John) (sex male))
   =>
   (printout t "John is a male." crlf))
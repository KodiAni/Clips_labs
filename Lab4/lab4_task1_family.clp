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

(deffunction print-parent (?role ?child ?parent)
   (printout t "The " ?role " of " ?child " is " ?parent "." crlf))

(deffunction print-parents (?child $?parents)
   (printout t "The parents of " ?child " are "
      (implode$ ?parents) "." crlf))

(deffunction print-person (?name ?value)
   (printout t ?name " is a " ?value "." crlf))

(defrule r1-father
   (declare (salience 90))
   (parent-relation (relation father-of) (child ?c) (parents ?p))
   =>
   (print-parent father ?c ?p))

(defrule r2-mother
   (declare (salience 80))
   (parent-relation (relation mother-of) (child ?c) (parents ?p))
   =>
   (print-parent mother ?c ?p))

(defrule r3-parents
   (declare (salience 70))
   (parent-relation (relation parents-of) (child ?c) (parents $?p))
   =>
   (print-parents ?c (nth$ 1 ?p) and (nth$ 2 ?p)))

(defrule r4-tom-father
   (declare (salience 60))
   (family-role (name ?n) (role father))
   =>
   (print-person ?n father))

(defrule r5-susan-mother
   (declare (salience 50))
   (family-role (name ?n) (role mother))
   =>
   (print-person ?n mother))

(defrule r6-john-son
   (declare (salience 40))
   (family-role (name ?n) (role son))
   =>
   (print-person ?n son))

(defrule r7-tom-male
   (declare (salience 30))
   (gender (name Tom) (sex male))
   =>
   (print-person Tom male))

(defrule r8-susan-female
   (declare (salience 20))
   (gender (name Susan) (sex female))
   =>
   (print-person Susan female))

(defrule r9-john-male
   (declare (salience 10))
   (gender (name John) (sex male))
   =>
   (print-person John male))

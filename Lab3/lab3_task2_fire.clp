(deftemplate burning
   (slot material))

(deftemplate material-category
   (slot name)
   (slot category))

(deftemplate fire-class
   (slot class))

(deffacts material-categories
   (material-category (name paper)      (category A))
   (material-category (name wood)       (category A))
   (material-category (name cloth)      (category A))
   (material-category (name oil)        (category B))
   (material-category (name gas)        (category B))
   (material-category (name grease)     (category B))
   (material-category (name electrical) (category C))
   (material-category (name magnesium)  (category D))
   (material-category (name sodium)     (category D))
   (material-category (name potassium)  (category D)))

(defrule identify-A
   (declare (salience 100))
   (burning (material ?m))
   (material-category (name ?m) (category A))
   (not (fire-class (class A)))
   =>
   (assert (fire-class (class A))))

(defrule identify-B
   (declare (salience 100))
   (burning (material ?m))
   (material-category (name ?m) (category B))
   (not (fire-class (class B)))
   =>
   (assert (fire-class (class B))))

(defrule identify-C
   (declare (salience 100))
   (burning (material ?m))
   (material-category (name ?m) (category C))
   (not (fire-class (class C)))
   =>
   (assert (fire-class (class C))))

(defrule identify-D
   (declare (salience 100))
   (burning (material ?m))
   (material-category (name ?m) (category D))
   (not (fire-class (class D)))
   =>
   (assert (fire-class (class D))))

(defrule advise-A
   (declare (salience 50))
   (fire-class (class A))
   =>
   (printout t "Class A fire: use heat-absorbing or combustion-retarding" crlf)
   (printout t "  extinguishers (water, water-based liquids, dry chemicals)." crlf))

(defrule advise-B
   (declare (salience 50))
   (fire-class (class B))
   =>
   (printout t "Class B fire: use dry chemicals, carbon dioxide, foam," crlf)
   (printout t "  or bromotrifluoromethane; exclude air, inhibit vapors," crlf)
   (printout t "  interrupt the combustion chain reaction." crlf))

(defrule advise-C
   (declare (salience 50))
   (fire-class (class C))
   =>
   (printout t "Class C fire: use nonconducting agent (dry chemicals," crlf)
   (printout t "  carbon dioxide, bromotrifluoromethane); cut off power" crlf)
   (printout t "  if possible." crlf))

(defrule advise-D
   (declare (salience 50))
   (fire-class (class D))
   =>
   (printout t "Class D fire: use smothering heat-absorbing chemicals that" crlf)
   (printout t "  do not react with the burning metal (trimethoxyboroxine," crlf)
   (printout t "  screened graphitized coke)." crlf))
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

(deffunction fire-advice (?class)
   (switch ?class
      (case A then
         (printout t "Class A fire: use heat-absorbing or combustion-retarding" crlf)
   (printout t "  extinguishers (water, water-based liquids, dry chemicals)." crlf)
         (return TRUE))
      (case B then
         (printout t "Class B fire: use dry chemicals, carbon dioxide, foam," crlf)
   (printout t "  or bromotrifluoromethane; exclude air, inhibit vapors," crlf)
   (printout t "  interrupt the combustion chain reaction." crlf)
         (return TRUE))
      (case C then
         (printout t "Class C fire: use nonconducting agent (dry chemicals," crlf)
   (printout t "  carbon dioxide, bromotrifluoromethane); cut off power" crlf)
   (printout t "  if possible." crlf)
         (return TRUE))
      (case D then
         (printout t "Class D fire: use smothering heat-absorbing chemicals that" crlf)
   (printout t "  do not react with the burning metal (trimethoxyboroxine," crlf)
   (printout t "  screened graphitized coke)." crlf)
         (return TRUE))
      (default (return FALSE))))

(deffunction show-unknown (?material)
   (printout t "Unknown material: " ?material crlf)
   (return FALSE))

(defrule identify-class
   (declare (salience 100))
   (burning (material ?m))
   (material-category (name ?m) (category ?c))
   (not (fire-class (class ?c)))
   =>
   (assert (fire-class (class ?c))))

(defrule advise-class
   (declare (salience 50))
   (fire-class (class ?c))
   =>
   (fire-advice ?c))

(defrule unknown-material
   (burning (material ?m))
   (not (material-category (name ?m)))
   =>
   (show-unknown ?m))

(deftemplate sensor
   (slot id (type INTEGER) (range 1 10))
   (slot state (allowed-symbols ok faulty) (default ok)))

(deftemplate warning-shown)

(deffacts initial-sensors
   (sensor (id 1))
   (sensor (id 2))
   (sensor (id 3))
   (sensor (id 4))
   (sensor (id 5))
   (sensor (id 6))
   (sensor (id 7))
   (sensor (id 8))
   (sensor (id 9))
   (sensor (id 10)))

(defrule warn-about-faults
   (sensor (id ?a) (state faulty))
   (sensor (id ?b&:(> ?b ?a)) (state faulty))
   (sensor (id ?c&:(> ?c ?b)) (state faulty))
   (not (warning-shown))
   =>
   (assert (warning-shown))
   (printout t "WARNING: Three or more sensors are faulty!" crlf))

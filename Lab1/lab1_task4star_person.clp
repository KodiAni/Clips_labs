(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female)))

(deffacts people
   (person (name John) (age 25) (gender male))
   (person (name Mary Jane) (age 30) (gender female))
   (person (name Olena) (age 20) (gender female)))
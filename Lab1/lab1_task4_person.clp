(deftemplate person
   (slot name)
   (slot age)
   (slot gender))

(deffacts people
   (person (name John) (age 25) (gender male))
   (person (name Mary) (age 30) (gender female))
   (person (name Olena) (age 20) (gender female)))
(deftemplate array-element
   (slot array-name)
   (slot index (type INTEGER))
   (slot value (type NUMBER)))

(deftemplate array-info
   (slot name)
   (slot size (type INTEGER))
   (slot default (type NUMBER)))

(deffacts sparse-arrays
   (array-info (name A) (size 10) (default 0))
   (array-element (array-name A) (index 0) (value 5))
   (array-element (array-name A) (index 3) (value -2))
   (array-element (array-name A) (index 7) (value 8))

   (array-info (name B) (size 100) (default 0))
   (array-element (array-name B) (index 12) (value 42))
   (array-element (array-name B) (index 55) (value 7)))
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
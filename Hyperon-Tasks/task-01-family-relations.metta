; Sample family knowledge graph

; Grandparents on Abebe's side
(Male Kassa)
(Female Almaz)

; Grandparents on Abebech's side
(Male Bekele)
(Female Roman)

; Parents, siblings, and extended family
(Male Abebe)
(Female Abebech)
(Female Selam)
(Male Tadesse)
(Male Dawit)
(Male Eyob)
(Female Betty)
(Female Hana)
(Male Samuel)
(Female Eden)
(Female Mimi)
(Male Noah)

; Parent relations for Abebe and his siblings
(Parent Kassa Abebe)
(Parent Almaz Abebe)
(Parent Kassa Selam)
(Parent Almaz Selam)
(Parent Kassa Tadesse)
(Parent Almaz Tadesse)

; Parent relations for Abebech and her sibling
(Parent Bekele Abebech)
(Parent Roman Abebech)
(Parent Bekele Dawit)
(Parent Roman Dawit)

; Parent relations for Eyob and Betty
(Parent Abebe Eyob)
(Parent Abebech Eyob)
(Parent Abebe Betty)
(Parent Abebech Betty)

; Children of Eyob's aunt Selam
(Parent Selam Hana)
(Parent Dawit Hana)
(Parent Selam Samuel)
(Parent Dawit Samuel)

; Children of Eyob's sister Betty
(Parent Betty Mimi)
(Parent Eden Mimi)
(Parent Betty Noah)
(Parent Eden Noah)

; Basic helper functions

; Return all parents of a person.
(= (get-parents $person)
   (match &self (Parent $parent $person) $parent))

; Return all children of a parent.
(= (get-children $parent)
   (match &self (Parent $parent $child) $child))

; Return the father of a person by combining Parent + Male.
(= (get-father $person)
   (match &self
      (, (Parent $parent $person)
         (Male $parent))
      $parent))

; Required task functions

; Return the mother of a person by combining Parent + Female.
(= (get-mother $person)
   (match &self
      (, (Parent $parent $person)
         (Female $parent))
      $parent))

; Return siblings who share at least one parent with the person.
(= (get-siblings $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $parent $sibling))
      (if (== $person $sibling) Empty $sibling)))

; Same idea as get-siblings, but keep only Male siblings.
(= (get-brothers $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $parent $sibling)
         (Male $sibling))
      (if (== $person $sibling) Empty $sibling)))

; Same idea as get-siblings, but keep only Female siblings.
(= (get-sisters $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $parent $sibling)
         (Female $sibling))
      (if (== $person $sibling) Empty $sibling)))

; Grandparents are just "parents of parents".
(= (get-grandparents $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $grandparent $parent))
      $grandparent))

; Male grandparents.
(= (get-grandfather $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $grandparent $parent)
         (Male $grandparent))
      $grandparent))

; Female grandparents.
(= (get-grandmother $person)
   (match &self
      (, (Parent $parent $person)
         (Parent $grandparent $parent)
         (Female $grandparent))
      $grandparent))

; Uncles are male siblings of one of the person's parents.

(= (get-uncles $person)
   (match &self
      (, (Parent $grandparent $parent)
         (Parent $grandparent $uncle)
         (Parent $parent $person)
         (Male $uncle))
      (if (== $parent $uncle) Empty $uncle)))

; Aunts are female siblings of one of the person's parents.
(= (get-aunts $person)
   (match &self
      (, (Parent $grandparent $parent)
         (Parent $grandparent $aunt)
         (Parent $parent $person)
         (Female $aunt))
      (if (== $parent $aunt) Empty $aunt)))

; Nieces are female children of one of the person's siblings.
(= (get-nieces $person)
   (match &self
      (, (Parent $shared-parent $person)
         (Parent $shared-parent $sibling)
         (Parent $sibling $child)
         (Female $child))
      (if (== $person $sibling) Empty $child)))

; Nephews are male children of one of the person's siblings.
(= (get-nephews $person)
   (match &self
      (, (Parent $shared-parent $person)
         (Parent $shared-parent $sibling)
         (Parent $sibling $child)
         (Male $child))
      (if (== $person $sibling) Empty $child)))

; Recursive ancestor function

(= (get-nth-predecessors $person 1)
   (get-parents $person))

(= (get-nth-predecessors $person $n)
   (if (> $n 1)
       (match &self
          (Parent $parent $person)
          (get-nth-predecessors $parent (- $n 1)))
       Empty))

; Example queries

! (get-parents Eyob)
! (get-children Abebech)
! (get-father Eyob)
! (get-mother Eyob)
! (get-siblings Eyob)
! (get-brothers Betty)
! (get-sisters Eyob)
! (get-grandparents Eyob)
! (get-grandfather Eyob)
! (get-grandmother Eyob)
! (get-uncles Eyob)
! (get-aunts Eyob)
! (get-nieces Eyob)
! (get-nephews Eyob)
! (get-nth-predecessors Eyob 1)
! (get-nth-predecessors Eyob 2)

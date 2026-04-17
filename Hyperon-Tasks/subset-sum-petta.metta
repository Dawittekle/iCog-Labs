; Subset Sum using PeTTa

; Core search helper

; Base case 1:

(= (subset-search () 0)
   ())


; Base case 2:

(= (subset-search () $target)
   (empty))


; Recursive case:

(= (subset-search (:: $x $xs) $target)
   (superpose (
      (subset-search $xs $target)
      (let $rest (subset-search $xs (- $target $x))
           (:: $x $rest)))))


; Public function required by the task

(= (find-subsets $nums $target)
   (collapse (subset-search $nums $target)))


; helper(count the number of elements in one subset)

(= (subset-length ())
   0)

(= (subset-length (:: $x $xs))
   (+ 1 (subset-length $xs)))


; Example runs

; The exact example from Task 1, with target 10.:

!(find-subsets (:: 3 (:: 7 (:: 2 (:: 5 ())))) 10)

; Another example with no solution:
!(find-subsets (:: 1 (:: 2 (:: 4 ()))) 10)

; Empty list with target 0:
; this should return the empty subset as the only valid answer.
!(find-subsets () 0)

; Tests

; These tests check correctness in a simple way.
; we test properties such as:
;   - number of solutions
;   - length of returned subsets

; For the Task example there should be exactly 2 solutions.
!(test
   (length (find-subsets (:: 3 (:: 7 (:: 2 (:: 5 ())))) 10))
   2)

; One of the solutions is (3 7), so its subset length is 2.
!(test
   (subset-length (:: 3 (:: 7 ())))
   2)

; If there is no valid subset, the result should be empty.
!(test
   (find-subsets (:: 1 (:: 2 (:: 4 ()))) 10)
   ())


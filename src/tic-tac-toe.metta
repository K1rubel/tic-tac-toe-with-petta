;; import py-call-helpers
!(import! &self ./py-call-helpers)


;; player symbols
!(bind! user-symbol (new-state NotAssigned))
!(bind! pc-symbol (new-state NotAssigned))

;; initial board state
!(bind! board-state (new-state ((E E E) (E E E) (E E E))))


; (: tic-tac-toe (-> Symbol))
(= (tic-tac-toe)
    (let* (($selected-shape (userinput "Select shape to play with ...: "))
           ($str-strip (str-call upper (str-call strip $selected-shape)))
           ($_ (change-state! user-symbol $str-strip))
           (($comp-symbol) (subtraction-atom (X O) ($str-strip)))
           ($_ (change-state! pc-symbol $comp-symbol))
           ;; assuming user plays first
           ($sdasd (py-call (print "The board is representd with numbers like this\n\t1 2 3\n\t4 5 6\n\t7 8 9\nenter a number to place your symbol")))     
                )
                (game)        
        ))

(= (game) 
        (let* (($user-move (userinput "Make a move.....:"))
                ($move-num (strtoInt (str-call strip $user-move)))
                ; ($__ (make-a-move (get-state user-symbol) (get-state board-state) (cell-pos $move-num)))
        )
        (make-a-move (get-state user-symbol) (get-state board-state) (cell-pos $move-num))))        

;; in a tit-tac-toe board represented by 1 - 9, determine cell position as (rowno colno)
(= (cell-pos $n)
        ((#// (- $n 1) 3) (% (- $n 1) 3))) ;; #// as one symbol represents integer division

; (: initial-move player board-state)        ;; if the type system was working
;; assuming the above board configuration this combinatiins represent the corner values ((0 0) (0 2) (2 0) (2 2))
(= (initial-move $player $board-state)
        (let $random-best-move (random-choice ((0 0) (0 2) (2 0) (2 2)))
                (make-a-move $player $board-state $random-best-move)))

; (: make-a-move (-> player board-state (Number Number)))                
(= (make-a-move $player $board-state ($row-num $pos))
        (let* (($row-to-change (index-atom $board-state $row))
                ; ($_ (println! (row to change $row-to-change)))
                ($updated-row (replace-by-index $row-to-change $player $pos))
                ; ($_ (println! (updated-row $updated-row)))
                ($new-board-state (replace-by-index $board-state $updated-row $row-num)))
                
                (change-state! board-state $new-board-state)))  

(= (replace-by-index $row $item $index)
        (if (== $row ())
                ()
                (let ($h $t) (decons-atom $row)
                        (if (== $index 0)
                                (cons-atom $item $t)
                                (let $r (eval (replace-by-index $t $item (- $index 1)))
                                        (eval (cons-atom $h $r)))))))                 
!(tic-tac-toe)
!(get-state board-state)
; !(let $a (get-state pc-symbol) (assignment $a))

;; Min max for tic-tac-toe
;; game starts with 9 empty cells 
; !(println! ("Initial Board state" (get-state board-state)))

;; cells numbered from left to right 1 - 9 
;; first tow       -- 1 2 3
;; second row      -- 4 5 6
;; third row       -- 7 8 9


; !(map-atom (get-state board-state) $row (== $row (E E E))) ;; -- (true true true) for an empty board

(= (random-choice $tuple) 
        (py-call (random.choice $tuple)))
       
;; hard code the first move so that a player starts from corner position, any corner, choose from first or last of the first and last row
;; $player -- X or O
;; a random choice function from python
; !(py-call (random.choice (1 2 3 4)))
             

; !(replace-by-index (E E E) X 1)                
; !(random-choice (1 2 3 4))

; !(make-a-move X (get-state board-state) (0 0))
; !(initial-move X (get-state board-state))
; !(get-state board-state)

(((E E X) (E E E) (E E E)) ;; first move
;; the first three moves by the next player could be
((((E E X) 
  (E O E) 
  (E E E)) 0)

)     ((E E X) 
                (E E E) 
                (O E E))       ((E E X) 
                                (E E O) 
                                (O E E))
)

(BSi 
        (BS1 
                (BS1-1 
                        (BS1-1-1 
                                (BS1-1-1-1 
                                        (BS1-1-1-1-1 
                                                (BS1-1-1-1-1-1 
                                                        (BS1-1-1-1-1-1-1 BS1-1-1-1-1-1-1-1) BS1-1-1-1-1-1-2) BS1-1-1-1-1-2 BS1-1-1-1-1-3) BS1-1-1-1-2 BS1-1-1-1-3 BS1-1-1-1-4) BS1-1-1-2 BS1-1-1-3 BS1-1-1-4 BS1-1-1-5) BS1-1-2 BS1-1-3 BS1-1-4 BS1-1-5 BS1-1-6) BS1-2 BS1-3 BS1-4 BS1-5 BS1-6 BS1-7) BS2 BS3 BS4 BS5 BS6 BS7 BS8)

; !(subtraction-atom (X O) (X))       

; !(cell-pos 1) ;; (0 0) 
; !(cell-pos 2) ;; (0 1)
; !(cell-pos 3) ;; (0 2)
; !(cell-pos 4) ;; (1 0)
; !(cell-pos 5) ;; (1 1)   
; !(cell-pos 6) ;; (1 2)
; !(cell-pos 7) ;; (2 0)
; !(cell-pos 8) ;; (2 1)
; !(cell-pos 9) ;; (2 2)


; !(get-metatype (atom_concat $ x))
; !(get-metatype $x)
; !(#// 42 5)
; !(#div 42 5)


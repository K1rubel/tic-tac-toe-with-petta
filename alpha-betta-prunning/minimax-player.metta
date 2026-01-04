!(import! &self ./helpers)
;; A "naked" Minimax algorithm to take ~30 seconds (or even longer) on an empty board.
;; 
;; Why is it slow?
;; On an empty board, Minimax calculates 9! (362,880) possible game states. Even for a fast computer, doing this recursively in an interpreted language is heavy.
;; 
;; To fix this, we need Alpha-Beta Pruning.
;; 
;; The Logic: Alpha-Beta Pruning
;; Imagine you are looking for the Maximum score. You find a move that gives you a score of 10 (a win). You don't need to check any other moves. 
;; You already found the best possible outcome. Stop checking and return 10.
;; 
;; add two variables:
;; 
;; $alpha: The best score the Maximizer can guarantee so far.
;; 
;; $beta: The best score the Minimizer can guarantee so far.
;; 
;; If $beta <= $alpha, we stop searching that branch (Pruning).

(= (minimax-player $bs $player)
   (let* (($opponent (get-opponent $player))
          ($empty-indices (get-empty-cells $bs () 0))
          ;; OPTIMIZATION: Sort moves to check Center (4) first!
          ($sorted-indices (prioritize-center $empty-indices))
          ($best-idx (find-best-move-loop $bs $sorted-indices -1000 -1 -1000 1000 $player $opponent)))
     
     (replace-by-index $bs $player $best-idx)))


;; Loop for the top-level moves (Root of the tree)
(= (find-best-move-loop $bs $candidates $best-score $best-move $alpha $beta $player $opponent)
   (if (== $candidates ())
       $best-move
       (let* ((($curr-idx $rest-candidates) (decons-atom $candidates))
              ($new-bs (replace-by-index $bs $player $curr-idx))
              
              ;; Call Minimax with alpha/beta
              ;; isMax is False because next turn is opponent
              ($score (minimax $new-bs False $alpha $beta $player $opponent)))
         
         ;; Update Best Score and Alpha
         (if (> $score $best-score)
             ;; Found a better move: update score, move, and alpha
             (let $new-alpha (max $alpha $score)
                  (find-best-move-loop $bs $rest-candidates $score $curr-idx $new-alpha $beta $player $opponent))
             ;; Score not better: keep going
             (find-best-move-loop $bs $rest-candidates $best-score $best-move $alpha $beta $player $opponent)))))   

(= (minimax $bs $isMax $alpha $beta $player $opponent)
   (let $score (evaluate-board $bs $player $opponent)
     ;; BASE CASE: Game Over
     (if (not (== $score 0))
         $score
         ;; BASE CASE: Draw
         (let $empty-cells (get-empty-cells $bs () 0) 
            (if (== $empty-cells ())
                0
                ;; RECURSIVE STEP
                (if $isMax
                    (run-max-loop $bs $empty-cells -1000 $alpha $beta $player $opponent)
                    (run-min-loop $bs $empty-cells 1000 $alpha $beta $player $opponent)))))))

;; ---------------------------------------------------------
;; MAXIMIZER LOOP (Your Turn)
;; ---------------------------------------------------------
(= (run-max-loop $bs $candidates $best-val $alpha $beta $player $opponent)
   (if (== $candidates ())
       $best-val
       (let* ((($idx $rest) (decons-atom $candidates))
              ($new-bs (replace-by-index $bs $player $idx))
              ;; Recurse
              ($val (minimax $new-bs False $alpha $beta $player $opponent))
              ;; Update Max Value
              ($new-best (max $best-val $val))
              ;; Update Alpha
              ($new-alpha (max $alpha $new-best)))
         
         ;; PRUNING CHECK: if beta <= alpha, stop!
         (if (<= $beta $new-alpha)
             $new-best ;; Prune (Return current best immediately)
             (run-max-loop $bs $rest $new-best $new-alpha $beta $player $opponent)))))

;; ---------------------------------------------------------
;; MINIMIZER LOOP (Opponent Turn)
;; ---------------------------------------------------------
(= (run-min-loop $bs $candidates $best-val $alpha $beta $player $opponent)
   (if (== $candidates ())
       $best-val
       (let* ((($idx $rest) (decons-atom $candidates))
              ($new-bs (replace-by-index $bs $opponent $idx))
              ;; Recurse
              ($val (minimax $new-bs True $alpha $beta $player $opponent))
              ;; Update Min Value
              ($new-best (min $best-val $val))
              ;; Update Beta
              ($new-beta (min $beta $new-best)))
         
         ;; PRUNING CHECK: if beta <= alpha, stop!
         (if (<= $new-beta $alpha)
             $new-best ;; Prune
             (run-min-loop $bs $rest $new-best $alpha $new-beta $player $opponent)))))             

!(minimax-player (E E E E E E E E E) X)             
; !(minimax (X X E E E E E E E) True -1000 1000 X O)             
; !(replace-by-index (1 2 3) X 2)
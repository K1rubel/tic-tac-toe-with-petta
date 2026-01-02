!(import_prolog_function atom_length)
!(import_prolog_function msort)

;; reading and writing from/to file
;; prolog's own open function
; 1. Import 'open' (This is safe because open returns a Stream)
!(import_prolog_function open)

; 2. Define the helpers using QUOTE
;    (quote (write ...)) ensures we pass a list [write, $s, $t] 
;    instead of trying to execute the function write.
(= (prolog-write $stream $text)
   (callPredicate (Predicate (quote (write $stream $text)))))

(= (prolog-close $stream)
   (callPredicate (Predicate (quote (close $stream)))))

; 3. Import a reader (safe because it returns a string)
!(import_prolog_function read_line_to_string)

; --- TEST ---
!(let* (
         ; Open file
         ($s (open "prolog_safe.txt" write))
         
         ; Write (returns true)
         ($_ (prolog-write $s (E E E X E E E)))
         ($_ (prolog-write $s "\nThis is the second line."))
        )
        ; Close
        (prolog-close $s)
   )

;; a function to read lines of a file until end of file string (end_of_file) is encountered
;; but of what use is that to what I am trying to achieve ?????
; (= (readLine $path read)
;     ())

; Output: true

; --- VERIFY ---
!(let* (
         ($s (open "prolog_safe.txt" read))
         ($line1 (read_line_to_string $s))
         ($line2 (read_line_to_string $s))
         ($line3 (read_line_to_string $s))
         ($_ (prolog-close $s))
        )
        ((eval (atom_length $line1)) $line2 $line3)
   )
; Output: "This method is robust."

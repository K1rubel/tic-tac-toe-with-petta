;; strip string input and uppercase
; !(py-call (print "\n 1 2 3\n 4 5 6\n 7 8 9"))
(= (py-print $x) (py-call (print $x)))
; !(py-print "\n 1 2 3\n 4 5 6")

(= (userinput $prompt) (py-call (input $prompt)))
(= (strtofloat $str) (py-call (float $str)))
(= (strtoInt $str) (py-call (int $str)))


(= (lengthy $iterable) ;; to avoid using "length" which is a built in petta function
   (py-call (len $iterable)))

; !(lengthy (1 2 3))

(= (strip $s)
   (let* (
          ; 1. Import the 'builtins' module
          ($builtins (py-call (importlib.import_module builtins)))
          ; 2. Get the 'str' class from builtins
          ($str_class (py-call (getattr $builtins str)))
         )
         ; 3. Call the unbound .strip method on the class, passing $s as 'self'
         (py-call (.strip $str_class $s))
   )
)

; ; --- Tests ---
; !(strip "   hello world   ") 
; ; Output: "hello world"

; !(strip "...hello..." ".")
; ; ; Output: "hello"

;; generic str method 
; Helper to get the Python 'str' class
(= (get-str-class)
   (let $builtins (py-call (importlib.import_module builtins))
         (py-call (getattr $builtins str))))

; Generic wrapper for 0-argument string methods (like upper, lower, strip)
(= (str-call $method $string)
   (let* (
          ($cls (get-str-class))          ; Get the class
          ($call (atom_concat . $method)) ; Create .method atom
         )
         (py-call ($call $cls $string))   ; Execute str.method(string)
   ))

; Generic wrapper for 1-argument string methods (like split sep, replace old new)
(= (str-call $method $string $arg1)
   (let* (
          ($cls (get-str-class))
          ($call (atom_concat . $method))
         )
         (py-call ($call $cls $string $arg1))
   ))

; Generic wrapper for 2-argument string methods (like replace)
(= (str-call $method $string $arg1 $arg2)
   (let* (
          ($cls (get-str-class))
          ($call (atom_concat . $method))
         )
         (py-call ($call $cls $string $arg1 $arg2))
   ))

!(str-call strip "       hello world      ")
!(str-call strip ".....hello world...." ".")

; Generic wrapper for 1-argument math functions
(= (math-call $func $arg)
   (let $call (atom_concat math. $func) ; Builds atoms like 'math.sin'
         (py-call ($call $arg))))

; ; Usage
; !(math-call sin 1.57)
; !(math-call floor 3.7)

;; accessing python's format string 
(= (py-format $template $arg1)
   (let $str (get-str-class)
         (py-call (.format $str $template $arg1))))

(= (py-format $template $arg1 $arg2)
   (let $str (get-str-class)
         (py-call (.format $str $template $arg1 $arg2))))

; 3. Define printf (Print Formatted)
(= (printf $template $arg1) 
   (println! (py-format $template $arg1)))

(= (printf $template $arg1 $arg2) 
   (println! (py-format $template $arg1 $arg2)))

; ; Example 1: Basic substitution
; !(printf "Hello, {}!" "PeTTa")   
; Formatting numbers (Python syntax)
; !(printf "Value: {:.2f}" 3.14159)

; Define slicing: L[start:stop]
(= (slice-list $list $start $stop)
   (let* (
          ; 1. Create slice using the atom 'builtins.slice'
          ;    This avoids passing a 'type' object as a function.
          ($s (py-call (builtins.slice $start $stop)))

          ; 2. Import operator module to handle indexing
          ($op (py-call (importlib.import_module operator)))
         )
         ; 3. Perform indexing using .getitem method on the operator module
         ;    Syntax: (.method $module_obj $arg1 $arg2)
         (py-call (.getitem $op $list $s))
   )
)

(= (slice-list $list $start $stop $step)
   (let* (
          ; 1. Create the slice object using the atom 'builtins.slice' directly
          ($s (py-call (builtins.slice $start $stop $step)))
          
          ; 2. Import the operator module
          ($op (py-call (importlib.import_module operator)))
         )
         ; 3. Perform indexing: list[slice]
         (py-call (.getitem $op $list $s))
   )
)


; List = (0 1 2 3 4 5 6 7 8 9)
; Slice [2:5] -> elements at index 2, 3, 4
!(slice-list (0 1 2 3 4 5 6 7 8 9) 2 5)
!(slice-list (0 1 2 3 4 5 6 7 8 9) 2 8 3)
; Output: (2 3 4)

; Slice [::2] -> Every second element (Start=None, Stop=None, Step=2)

;; the implementation above doesnt work for what is below
; ; Note: We must pass 'None' for omitted arguments. 
; ; In MeTTa, we can define a 'None' helper or import it.
; (= (None) (py-call (eval "None")))

; !(slice-list (0 1 2 3 4 5) (None) (None) 2)
; ; Output: (0 2 4)

; ; Slice [::-1] -> Reverse the list
; !(slice-list (A B C D) (None) (None) -1)
; ; Output: (D C B A)


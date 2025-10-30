(* Tail-recursive OCaml function to calculate factorial *)
let factorial n =
  let rec factorial_helper acc i =
    if i <= 1 then acc
    else factorial_helper (acc * i) (i - 1)
  in
  if n < 0 then invalid_arg "Factorial is not defined for negative numbers"
  else factorial_helper 1 n

(* Example usage *)
let () =
  print_int (factorial 5);
  print_newline ();
  print_int (factorial 0);
  print_newline ()
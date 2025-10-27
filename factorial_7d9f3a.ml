(* OCaml program to calculate factorial recursively *)

let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  print_endline "Factorial Calculator";
  print_endline ("5! = " ^ string_of_int (factorial 5));
  print_endline ("0! = " ^ string_of_int (factorial 0));
  print_endline ("1! = " ^ string_of_int (factorial 1));
  print_endline ("10! = " ^ string_of_int (factorial 10))
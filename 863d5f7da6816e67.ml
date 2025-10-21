let is_even n = 
  n mod 2 = 0

(* Test the function *)
let () =
  Printf.printf "Is 10 even? %b\n" (is_even 10);
  Printf.printf "Is 7 even? %b\n" (is_even 7)
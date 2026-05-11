let factorial n =
  let rec aux n acc =
    if n <= 1 then acc
    else aux (n - 1) (n * acc)
  in
  aux n 1

(* Exemplo de uso *)
let () =
  Printf.printf "5! = %d\n" (factorial 5);
  Printf.printf "10! = %d\n" (factorial 10)

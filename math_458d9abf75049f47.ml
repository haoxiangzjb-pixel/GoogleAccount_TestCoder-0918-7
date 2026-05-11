(* Math module - OCaml mathematical functions *)

module Math = struct
  (* Constants *)
  let pi = 4.0 *. atan 1.0
  let e = exp 1.0

  (* Basic arithmetic *)
  let square x = x *. x
  let cube x = x *. x *. x

  (* Trigonometric functions (degrees) *)
  let deg_to_rad d = d *. pi /. 180.0
  let sin_deg d = sin (deg_to_rad d)
  let cos_deg d = cos (deg_to_rad d)
  let tan_deg d = tan (deg_to_rad d)

  (* Power and roots *)
  let power base exp = base ** exp
  let sqrt x = sqrt x
  let cbrt x = x ** (1.0 /. 3.0)

  (* Logarithmic functions *)
  let log10 x = log x /. log 10.0
  let log2 x = log x /. log 2.0

  (* Utility functions *)
  let abs_float x = if x < 0.0 then -.x else x
  let clamp ~min ~max x = max min (min max x)
  let lerp a b t = a +. (b -. a) *. t

  (* Factorial (integer) *)
  let rec factorial n =
    if n <= 1 then 1 else n * factorial (n - 1)

  (* Fibonacci (integer) *)
  let rec fibonacci n =
    if n <= 0 then 0
    else if n = 1 then 1
    else fibonacci (n - 1) + fibonacci (n - 2)
end

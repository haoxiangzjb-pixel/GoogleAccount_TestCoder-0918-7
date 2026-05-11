(* Math module with various mathematical functions *)

(* Constants *)
let pi = 4.0 *. atan 1.0
let e = exp 1.0

(* Basic operations *)
let square x = x *. x
let cube x = x *. x *. x

(* Trigonometric functions (degrees) *)
let deg_to_rad deg = deg *. pi /. 180.0
let sin_deg deg = sin (deg_to_rad deg)
let cos_deg deg = cos (deg_to_rad deg)
let tan_deg deg = tan (deg_to_rad deg)

(* Power and roots *)
let power base exp = base ** exp
let sqrt x = sqrt x
let cbrt x = x ** (1.0 /. 3.0)

(* Logarithms *)
let log10 x = log x /. log 10.0
let log2 x = log x /. log 2.0

(* Utility functions *)
let abs_float x = if x < 0.0 then -.x else x
let clamp ~min ~max x = max min (min max x)
let lerp a b t = a +. (b -. a) *. t

(* Integer factorial *)
let rec factorial n =
  if n <= 1 then 1 else n * factorial (n - 1)

(* Fibonacci sequence *)
let rec fibonacci n =
  if n <= 0 then 0
  else if n = 1 then 1
  else fibonacci (n - 1) + fibonacci (n - 2)

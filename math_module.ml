(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算两数的最大值 *)
  let max a b = if a > b then a else b

  (* 计算两数的最小值 *)
  let min a b = if a < b then a else b

  (* 计算阶乘 - 整数版本 *)
  let factorial n =
    if n < 0 then 1
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = sqrt x

  (* 计算自然对数 *)
  let ln x = log x

  (* 计算以10为底的对数 *)
  let log10 x = log10 x

  (* 计算正弦值 *)
  let sin x = sin x

  (* 计算余弦值 *)
  let cos x = cos x

  (* 计算正切值 *)
  let tan x = tan x

  (* 计算反正弦值 *)
  let asin x = asin x

  (* 计算反余弦值 *)
  let acos x = acos x

  (* 计算反正切值 *)
  let atan x = atan x

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = sqrt (((x2 -. x1) ** 2.) +. ((y2 -. y1) ** 2.))

  (* 将角度从度转换为弧度 *)
  let deg_to_rad deg = deg *. 3.141592653589793238 /. 180.0

  (* 将角度从弧度转换为度 *)
  let rad_to_deg rad = rad *. 180.0 /. 3.141592653589793238
end

(* 示例用法 *)
let () =
  Printf.printf "Square of 5: %f\n" (Math.square 5.0);
  Printf.printf "Cube of 3: %f\n" (Math.cube 3.0);
  Printf.printf "Absolute value of -10: %f\n" (Math.abs (-10.0));
  Printf.printf "Max of 5 and 7: %f\n" (Math.max 5.0 7.0);
  Printf.printf "Factorial of 5: %d\n" (Math.factorial 5);
  Printf.printf "2^8: %f\n" (Math.power 2.0 8.0);
  Printf.printf "Square root of 16: %f\n" (Math.sqrt 16.0);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (Math.distance 0.0 0.0 3.0 4.0)
(* 数学函数模块 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x < 0.0 then -.x else x

  (* 计算两数的平均值 *)
  let average a b = (a +. b) /. 2.0

  (* 计算两数的最大值 *)
  let max a b = if a > b then a else b

  (* 计算两数的最小值 *)
  let min a b = if a < b then a else b

  (* 计算幂次方 *)
  let power base exp = 
    if exp = 0 then 1.0
    else 
      let rec pow acc n = 
        if n = 0 then acc
        else pow (acc *. base) (n - 1)
      in
      if exp > 0 then pow 1.0 exp
      else 1.0 /. (pow 1.0 (-exp))

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then invalid_arg "factorial: argument must be non-negative"
    else fact 1 n

  (* 计算两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))

  (* 将角度从度转换为弧度 *)
  let degrees_to_radians deg = deg *. (3.14159265358979323846 /. 180.0)

  (* 将角度从弧度转换为度 *)
  let radians_to_degrees rad = rad *. (180.0 /. 3.14159265358979323846)
end
(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x + y
  let subtract x y = x - y
  let multiply x y = x * y
  let divide x y = 
    if y = 0 then failwith "Division by zero"
    else x / y

  (* 幂运算 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 求平方根 - 使用牛顿法 *)
  let sqrt x =
    if x < 0 then failwith "Square root of negative number"
    else
      let rec iter guess =
        let new_guess = (guess +. x /. guess) /. 2.0 in
        if abs_float (new_guess -. guess) < 0.000001 then new_guess
        else iter new_guess
      in
      iter 1.0

  (* 绝对值 *)
  let abs x = if x < 0 then -x else x

  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y

  (* 阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* 判断是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let rec check i =
        if i * i > n then true
        else if n mod i = 0 then false
        else check (i + 2)
      in
      check 3

  (* 圆周率 *)
  let pi = 3.14159265358979323846

  (* 正弦函数（使用泰勒级数） *)
  let sin x =
    let x = x -. (floor (x /. (2.0 *. pi)) *. 2.0 *. pi) in
    let rec sin_iter term n sum =
      if abs_float term < 1e-10 then sum
      else
        let next_term = -. (term *. x *. x) /. float ((2 * n + 1) * (2 * n)) in
        sin_iter next_term (n + 1) (sum +. next_term)
    in
    sin_iter x 1 x

  (* 余弦函数（使用泰勒级数） *)
  let cos x =
    let x = x -. (floor (x /. (2.0 *. pi)) *. 2.0 *. pi) in
    let rec cos_iter term n sum =
      if abs_float term < 1e-10 then sum
      else
        let next_term = -. (term *. x *. x) /. float ((2 * n) * (2 * n - 1)) in
        cos_iter next_term (n + 1) (sum +. next_term)
    in
    cos_iter 1.0 1 1.0
end
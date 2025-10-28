(* OCaml数学函数模块接口 *)
module Math : sig
  (* 基本算术运算 *)
  val add : int -> int -> int
  val subtract : int -> int -> int
  val multiply : int -> int -> int
  val divide : int -> int -> int

  (* 幂运算 *)
  val power : int -> int -> int

  (* 求平方根 *)
  val sqrt : float -> float

  (* 绝对值 *)
  val abs : int -> int

  (* 最大值和最小值 *)
  val max : int -> int -> int
  val min : int -> int -> int

  (* 阶乘 *)
  val factorial : int -> int

  (* 判断是否为质数 *)
  val is_prime : int -> bool

  (* 圆周率 *)
  val pi : float

  (* 三角函数 *)
  val sin : float -> float
  val cos : float -> float
end
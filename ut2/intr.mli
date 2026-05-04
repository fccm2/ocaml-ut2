type t
val next : t -> t
val prev : t -> t
val eq : t -> t -> t

val  plus  : t -> t -> t
val  minus : t -> t -> t
val  mult  : t -> t -> t
val  div   : t -> t -> t

val zero : t

val lt : t -> t -> t
val gt : t -> t -> t

val next_for : t -> int -> t
val i : t -> int

val c_o : int -> char option
val c : int -> char
val cn : int -> char


type t
val mk : char list -> t
val access : t -> int -> char
val access_o : t -> int -> char option
val xmk : t -> char list
val imk : (int -> char) -> int -> char list
val idt : string -> t
val split_on : string -> string list

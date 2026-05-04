type 'a t
val fld : ('a -> 'b) -> 'a list -> 'b list
val fld_lf : ('a -> 'b -> 'a) -> 'a -> 'b list -> 'a
val rev : 'a list -> 'a list

val fld_rt : ('a -> 'a) -> 'a list -> 'a list
val fld_rt2 : ('a -> 'b) -> 'a list -> 'b list


val cmb2_lst : 'a list -> ('a * 'a) list
val cmb2 : ('a -> 'a -> 'b) -> 'a list -> 'b list
val cmb2_fold : ('a list -> 'b -> 'b -> 'a list) -> 'b list -> 'a list -> 'a list
val cmb2_map : ('a -> 'a -> 'a * 'a) -> 'a list -> 'a list
val cmb2_filter : ('a -> 'a -> bool) -> 'a list -> 'a list
(** *)

(**
{[

]}

*)


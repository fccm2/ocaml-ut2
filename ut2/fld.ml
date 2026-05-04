type 'a t = 'a list

let rev l =
  let rec aux_0 acc l =
    match l with
    | v::l -> aux_0 (v::acc) l | [] -> acc
  in aux_0 [] l
;;
let fld f l =
  let rec aux_1 acc l =
    match l with
    | v::l -> aux_1 ((f v)::acc) l | [] -> acc
  in aux_1 [] l
;;

let fld_rt f l = rev (fld f l)
let fld_lf f ini l =
  let rec aux_1 l ini =
    match l with
    | v::l -> let ini = (f ini v) in aux_1 l ini | [] -> ini
  in aux_1 l ini
;;

let fld_rt2 = fld_rt
let fld_rt1 = fld_rt


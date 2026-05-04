(* combinate 2 items from a lst. *)

let comb2 f ls =
  let rec aux ls acc =
    match ls with
    | [] -> (List.rev acc)
    | hd :: tl ->
        let acc =
          List.fold_left (fun acc this -> (f hd this)::acc) acc tl
        in
        aux tl acc
  in
  aux ls []

(*
let ls = [1; 2; 3; 4; 5]

let () =
  let pairs =
    comb2 (fun v1 v2 -> (v1, v2)) ls
  in
  List.iter (fun (v1, v2) ->
    Printf.printf " (%d, %d)\n" v1 v2
  ) pairs
*)

let comb2_lst ls =
  comb2 (fun v1 v2 -> (v1, v2)) ls

(* here is the eq w/ a fold meth: *)

let comb2_fold f ls init =
  let rec aux ls acc =
    match ls with
    | [] -> (List.rev acc)
    | x::xs ->
        let acc =
          List.fold_left (fun acc y ->
            (f acc x y)
          ) acc xs
        in
        aux xs acc
  in
  aux ls init

(*
let ls = [1; 2; 3; 4]

let () =
  let found =
    comb2_fold (fun acc v1 v2 ->
      (v1, v2)::acc
    ) ls []
  in
  List.iter (fun (v1, v2) ->
    Printf.printf " (%d, %d)\n" v1 v2
  ) found
*)

(*
Result:
*)

(*
 (1, 5)
 (1, 6)
 (2, 6)
*)

(* map f: *)

let comb2_map f ls =
  let rec aux ls acc =
    match ls with
    | [] -> (List.rev acc)
    | x::xs ->
        let x, ys =
          List.fold_left (fun (x, ys) y ->
            let x, y = (f x y) in
            (x, y::ys)
          ) (x, []) xs
        in
        aux (List.rev ys) (x::acc)
  in
  aux ls []

(*
let ls = [ 1.0; 2.0; 3.0; 4.0; 5.0; 6.0 ]

let () =
  let fs =
    comb2_map (fun v1 v2 ->
      match (v1, v2) with
      | (5.0, 4.0) | (4.0, 5.0) -> (4.0 -. 0.2, 5.0 +. 0.2)
      | orig -> orig
    ) ls
  in
  List.iter (fun (v) ->
    Printf.printf " (%g)\n" v
  ) fs
*)

(*
Reslut:
*)

(*
 (1)
 (2)
 (3)
 (3.8)
 (5.2)
 (6)
*)

(*
filter, w/ a predicate, based on all possible pair combinaisions, of the
items from the in/ lst,
*)

(* filter, with a predicate, from all comb's of 2 elem's, *)

let comb2_filter p ls =
  let rec aux ls acc =
    match ls with
    | [] -> (List.rev acc)
    | x::xs ->
        let _acc, ys =
          List.fold_left (fun (acc, ys) y ->
            if (p x y)
            then (acc, y::ys)
            else (false, ys)
          ) (true, []) xs
        in
        let acc = if _acc then x::acc else acc in
        let ys = List.rev ys in
        aux ys acc
  in
  aux ls []

(*
let ls = [1; 2; 3; 4; 5; 6]

let () =
  let fs =
    comb2_filter (fun v1 v2 ->
      match (v1, v2) with
      | (5, 4) | (4, 5) -> false
      | _ -> true
    ) ls
  in
  List.iter (fun (v) ->
    Printf.printf " (%d)\n" v
  ) fs
*)

(*
Result:
*)

(*
 (1)
 (2)
 (3)
 (6)
*)

let cmb2_lst    = comb2_lst
let cmb2        = comb2
let cmb2_fold   = comb2_fold
let cmb2_map    = comb2_map
let cmb2_filter = comb2_filter


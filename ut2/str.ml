let split_on s =
  let n = String.length s in
  let cat cs = (String.concat "") (List.rev_map (String.make 1) cs) in
  let rec aux d acc1 acc2 =
    if d >= n
    then let s = cat acc1 in let acc2 = (s::acc2) in (List.rev acc2)
    else match String.get s d with
      ' ' -> let s = cat acc1 in aux (d+1) ([]) (s::acc2)
    | c -> aux (d+1) (c::acc1) (acc2)
  in aux 0 [] []
type t=string
let mk l =
  let rec aux_4 acc l =
    match l with
    |c::cs->aux_4 (((String.make 1)c)::acc)cs
    |[]-> String.concat "" (List.rev acc)
  in aux_4 [] l
let access s o = String.get s o; ;;
let access_o s o = try Some(String.get s o) with _ -> None; ;;
let xmk t =
  let rec aux_1 x ac =
    match access_o t x with Some(c) -> aux_1 (x+1) (c::ac)
    |None -> List.rev ac
  in aux_1 0 []
let imk f n =
  let rec aux_0 x ac =
    if x <= 0 then List.rev ac
    else aux_0 (x-1) ((f (n-x))::ac)
  in aux_0 n []
let idt t= t

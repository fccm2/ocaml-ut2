module Sr = String
exception Found of int
let s_c_l_f s c d =
  let n = Sr.length s in
  if d >= n then (-1) else
  try
   for i = d to pred n do
    let cn = Sr.get s i in
    if cn = c then (raise (Found i ))
   done;
   (-1)
  with Found d -> d

let match_2 s pt d =
  if (String.length pt)=0 then None else
  if (String.length s)=0 then None else
  let n0 = String.length pt in
  let c1 = Sr.get pt 0 in
  match s_c_l_f s c1 d with
  | -1 -> None
  | m ->
    let s3 = String.sub s (m) (n0) in
    if pt = s3 then Some m else None

let replace_0 s repl =
  let (pt, rpl) = repl in
  let n0 = String.length pt in
  if n0=0 then failwith "replace" else
  let ln = String.length s in
  let rec aux rs d =
    match rs with
    | None -> (
      match match_2 s pt d with
      | None -> rs
      | Some m ->
        let rs =
          let s1 = String.sub s 0 m in
          let s3 = String.sub s (m+n0) (ln-(m+n0)) in
          Some ( (s1 ^rpl^ s3) )
        in
        aux rs (m+n0)
      )
    | Some r ->
      match match_2 r pt d with
      | None -> rs
      | Some m ->
        let lr = String.length r in
        let rs =
          let s1 = String.sub r 0 m in
          let s3 = String.sub r (m+n0) (lr-(m+n0)) in
          Some ( (s1 ^rpl^ s3) )
        in
        aux rs (m+n0)
  in
  aux None 0

let replace_5 s repl_l =
  let rec aux repl_l s =
    match repl_l with
    | repl::repl_l ->
       let r = replace_0 s repl in
      (match r with
       | Some r -> aux repl_l r
       | None -> raise Not_found)
    | [] -> s
  in
  aux repl_l s

let replace_7 s repl_l =
  try Some(replace_5 s repl_l)
  with Not_found -> None

let replace_6 s repl_l =
  try replace_5 s repl_l
  with Not_found -> s

let replace     = replace_6
let replace_exn = replace_5
let replace_opt = replace_7

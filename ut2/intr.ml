type t=int
let zero = 0
let next_for v v1 = ( + ) v v1
let next v = v + 1
let prev v = v - 1
let eq v0 v1 = if ( = ) v0 v1 then 1 else 0
let lt v0 v1 = if ( < ) v0 v1 then -1 else 1
let gt v0 v1 = if ( > ) v0 v1 then 1 else -1
let plus v0 v1 = ( + ) v0 v1
let minus v0 v1 = ( - ) v0 v1
let mult v0 v1 = ( * ) v0 v1
let div v0 v1 = ( / ) v0 v1
let i v= v
let c = (char_of_int )
let c_o i=try Some(char_of_int i) with _ -> None
let cn i= char_of_int(i land 0xff)

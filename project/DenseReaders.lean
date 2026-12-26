import Lean.Elab.Term
import Lean.Elab.BuiltinTerm

/-! Reader for proposed numerical arrays. It emits only numerals and
constructor applications. No proof can be supplied in this format. -/

namespace DenseReaders
open Lean Elab Term

private def lookup : ByteArray := Id.run do
  let chars := "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toUTF8
  let mut t := ByteArray.mk (Array.replicate 256 255)
  for i in [:chars.size] do
    t := t.set! (chars[i]!.toNat) i.toUInt8
  return t

private def ten (a : ByteArray) (k : Nat) : Nat := Id.run do
  let mut u : UInt64 := 0
  for i in [k:k+10] do
    u := (u <<< 6) + lookup[a[i]!.toNat]!.toUInt64
  return u.toNat

private def many (a : ByteArray) (k n : Nat) : Nat := Id.run do
  let mut u := 0
  for i in [k:k+n] do
    u := (u <<< 6) + lookup[a[i]!.toNat]!.toNat
  return u

private def gather (a : ByteArray) (k : Nat) : Nat → Nat
  | n => Id.run do
    let mut lim := n
    let mut arr := Array.mkEmpty n
    for j in [:n] do
      let p := k+20*j
      arr := arr.push (((ten a p) <<< 60) + ten a (p+10))
    let mut bits := 256
    for _ in [:n] do
      if lim < 2 then break
      for i in [:lim/2] do
        let z := arr[2*i]! + (arr[2*i+1]! <<< bits)
        arr := arr.set! i z
      if lim%2 == 1 then arr := arr.set! (lim/2) arr[lim-1]!
      bits := 2*bits
      lim := (lim+1)/2
    return (arr[0]?).getD 0

private def offset (n : Nat) := ((((1:Nat) <<< (256*n))-1)/(2^256-1)) <<< 119
private def whole (a : ByteArray) (k n : Nat) : Int :=
  (gather a k n : Int) - offset n

private def signed (z : Int) : Expr := match z with
  | .ofNat n => mkApp (Lean.mkConst ``Int.ofNat) (mkRawNatLit n)
  | .negSucc n => mkApp (Lean.mkConst ``Int.negSucc) (mkRawNatLit n)

private def nil (e : Expr) := mkApp (Lean.mkConst ``List.nil [levelZero]) e
private def cons (e : Expr) (x xs : Expr) := mkApp3 (Lean.mkConst ``List.cons [levelZero]) e x xs
private def collect (e : Expr) (xs : Array Expr) :=
  xs.foldr (init:=nil e) (fun x ys => cons e x ys)
private def pair (X Y a b : Expr) := mkApp4 (Lean.mkConst ``Prod.mk [levelZero,levelZero]) X Y a b
private def number := Lean.mkConst ``Nat
private def duo := mkApp2 (Lean.mkConst ``Prod [levelZero,levelZero]) number number

elab "wideColumn% " n:num arg:str : term => do
  let s := arg.getString.toUTF8
  if s.size != n.getNat * 20 then throwErrorAt arg "column length"
  return signed (whole s 0 n.getNat)

private def mkSites (s : ByteArray) (k d ng np : Nat) :
    Expr × Array Int × Nat := Id.run do
  let mut v := #[]
  let mut sites := #[]
  let mut basis := #[]
  let mut i := k
  for _ in [:ng] do
    let q := many s i 3
    let w := many s (i+3) 4
    i := i+7
    let mut a := mkApp2 (Lean.mkConst `SphericalDesigns.Dense.Site.mk) (mkRawNatLit q) (mkRawNatLit w)
    for c in [:5] do
      let absent := c == 4 && q >= 110
      let y := if absent then 0 else whole s i d
      if !absent then i := i+20*d
      v := v.push y
      a := mkApp a (signed y)
    sites := sites.push a
  for _ in [:np] do
    let x := whole s i d
    v := v.push x
    basis := basis.push (signed x)
    i := i+20*d
  let mid := whole s i d
  v := (v.push mid).push (2^82)
  let b := mkApp3 (Lean.mkConst `SphericalDesigns.Dense.Bank.mk)
    (collect (Lean.mkConst `SphericalDesigns.Dense.Site) sites) (signed mid)
    (collect (Lean.mkConst ``Int) basis)
  return (b,v,i+20*d)

private def patch (s : ByteArray) (i0 d : Nat) (v : Array Int) : Expr × Nat := Id.run do
  let mut p := Lean.mkConst `SphericalDesigns.Dense.Update.mk
  let mut i := i0
  let pad : Int := ((offset d >>> 7 : Nat) : Int)
  for _ in [:4] do
    let n := many s i 3
    i := i+3
    let mut data := #[]
    for _ in [:n] do
      let a := many s i 3
      let w := (many s (i+3) 14 : Int) - 2^83
      i := i+17
      let y := v[a]!
      let z := w*y
      let t := (pad + if z < 0 then -y else y).toNat
      let tag := (t <<< 64) + ((t >>> 256) &&& (2^64-1))
      data := data.push (pair number number (mkRawNatLit tag) (mkRawNatLit z.natAbs))
    p := mkApp p (collect duo data)
  return (p,i)

private def factors (s : ByteArray) (i0 d group : Nat) : Expr × Nat := Id.run do
  let mut rows := #[]
  let mut i := i0
  let mut batch := #[]
  for j in [:d] do
    batch := batch.push (mkRawNatLit (whole s i (j+1)).toNat)
    i := i+20*(j+1)
    if batch.size == group || j+1 == d then
      rows := rows.push (mkApp2 (Lean.mkConst `SphericalDesigns.Dense.Batch.mk)
        (mkRawNatLit (j+1)) (collect number batch))
      batch := #[]
  return (collect (Lean.mkConst `SphericalDesigns.Dense.Batch) rows,i)

elab "bundle% " arg:str : term => do
  let s := arg.getString.toUTF8
  let L := many s 0 3
  let p := many s 3 1
  let mid := many s 4 3
  let h := many s 7 4
  let d := (L+1-p)/2
  let ng := many s 11 3
  let np := many s 14 3
  let count := many s 17 3
  let group := many s 20 2
  let (bank,v,k) := mkSites s 22 d ng np
  let data := mkApp5 (Lean.mkConst `SphericalDesigns.Dense.Data.mk)
    (mkRawNatLit L) (mkRawNatLit mid) (mkRawNatLit p) (mkRawNatLit h) bank
  let mut i := k
  let mut plans := #[]
  for _ in [:count] do
    let lo := many s i 3
    let hi := many s (i+3) 3
    let (u,j) := patch s (i+6) d v
    let (f,l) := factors s j d group
    i := l
    plans := plans.push (mkApp4 (Lean.mkConst `SphericalDesigns.Dense.Plan.mk)
      (mkRawNatLit lo) (mkRawNatLit hi) u f)
  if i != s.size then throwErrorAt arg "unexpected buffer length"
  let T := Lean.mkConst `SphericalDesigns.Dense.Plan
  return pair (Lean.mkConst `SphericalDesigns.Dense.Data) (mkApp (Lean.mkConst ``List [levelZero]) T)
    data (collect T plans)

end DenseReaders

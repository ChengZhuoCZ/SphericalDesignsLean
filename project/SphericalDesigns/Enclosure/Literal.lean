import Lean.Elab.Term
import Lean.Elab.BuiltinTerm

/-! Large untrusted candidates are read as natural-number literals.
The decoder has no access to any proof term. Pairs of equal-width blocks
are concatenated to avoid quadratic repeated shifting. -/
namespace SphericalDesigns.Construction.Enclosure.Literal
open Lean Elab Term

private def lookup : ByteArray := Id.run do
  let chars := "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toUTF8
  let mut t := ByteArray.mk (Array.replicate 256 255)
  for i in [:chars.size] do
    t := t.set! (chars[i]!.toNat) i.toUInt8
  return t

def radix64 (s : ByteArray) : Option Nat := do
  let mut a : Array Nat := #[]
  let mut z := 0
  let mut j := (10-s.size%10)%10
  for c in s do
    let b := lookup[c.toNat]!
    guard (b != 255)
    z := (z <<< 6) + b.toNat
    j := j+1
    if j == 10 then
      a := a.push z
      z := 0
      j := 0
  let mut bits := 60
  for _ in [:a.size] do
    if a.size ≤ 1 then break
    let mut b : Array Nat := #[]
    let mut i := a.size%2
    if i == 1 then b := b.push a[0]!
    for _ in [:a.size/2] do
      b := b.push ((a[i]! <<< bits) + a[i+1]!)
      i := i+2
    bits := 2*bits
    a := b
  return (a[0]?).getD 0

elab "wideNat% " arg:str : term => do
  let some n := radix64 arg.getString.toUTF8 | throwErrorAt arg "invalid digit"
  return mkRawNatLit n

end SphericalDesigns.Construction.Enclosure.Literal


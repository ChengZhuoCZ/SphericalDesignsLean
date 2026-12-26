import Lean.Elab.Term
import Lean.Elab.BuiltinTerm

/-! A notation for large candidate natural numbers. Only a literal
is emitted. It cannot produce a proof. All uses of these data are
quantified universally in the certificate theorem. -/
namespace SphericalDesigns.Orbits.Literals
open Lean Elab Term

private def alphabet : ByteArray :=
  "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toUTF8

private def lookup : ByteArray := Id.run do
  let mut table := ByteArray.mk (Array.replicate 256 255)
  for i in [:alphabet.size] do
    table := table.set! (alphabet[i]!.toNat) i.toUInt8
  return table

/-- Decode big-endian base-64 digits without padding. -/
def number (bytes : ByteArray) : Option Nat := do
  let mut groups : Array Nat := #[]
  let mut g := 0
  let mut i := 0
  for b in bytes do
    let a := lookup[b.toNat]!
    if a == 255 then return ← none
    g := (g <<< 6) + a.toNat
    i := i+1
    if i == 10 then
      groups := groups.push g
      g := 0
      i := 0
  let mut r := 0
  for x in groups do
    r := (r <<< 60) + x
  return (r <<< (6*i)) + g

elab "packedNat% " arg:str : term => do
  let some n := number arg.getString.toUTF8 | throwErrorAt arg "invalid digit"
  return mkRawNatLit n

end SphericalDesigns.Orbits.Literals

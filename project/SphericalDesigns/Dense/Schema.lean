import SphericalDesigns.Dense.Core

/-! Compressed updates for a sequence of bands of one parity. -/
namespace SphericalDesigns.Dense
noncomputable section
set_option maxRecDepth 131072

structure Prices where
  big : Int
  small : Int
  good : Int
  weak : Int
  bad : Int
  loss : Int

def price (q m : Nat) : Prices :=
  let h := if q == 15 then 19 else 22
  let v : Int := q
  if (if q == 13 then m ≤ 6 else 100*m ≤ h*q) then
    ⟨60*v,60*v,60*v,60*v,0,0⟩
  else if q != 13 && 100*m < (100-h)*q then
    ⟨27*v,-39*v,13*v,0,0,-16*v⟩
  else
    let w : Int := if (if q == 13 then m ≤ 19 else 100*m ≤ (100+h)*q) then -375
      else -10000 * ((max 1 ((2*m+q)/(2*q)-1) : Nat) : Int)^2
    ⟨w*v,w*v,0,0,w*v,w*v⟩

def blank : Prices := ⟨0,0,0,0,0,0⟩

/-- The two signed meridian columns, two east columns, and the
first-alias difference, all in integer units of 2⁻⁸². -/
structure Site where
  q : Nat
  w : Nat
  a : Int
  b : Int
  s : Int
  t : Int
  f : Int

structure Bank where
  groups : List Site
  middle : Int
  poly : List Int

structure Data where
  L : Nat
  mid : Nat
  p : Nat
  margin : Nat
  bank : Bank

def dim (D : Data) := (D.L+1-D.p)/2
def exponentP : Int := 2^77
def one : Int := 2^82

def deduct (d : Nat) (f w : Int) (xs : List Duo) :=
  if w = 0 then xs else pair d f w :: xs

def up (d L lo hi : Nat) (old : Option Nat) (g : Site) (r : Update) : Update :=
  let c := price g.q hi
  let t := match old with | none => blank | some u => price g.q u
  ⟨deduct d g.a (c.big-t.big) (deduct d g.b (c.small-t.small) r.main),
   deduct d g.s (c.good-t.good) (deduct d g.t (c.weak-t.weak) r.east),
   deduct d g.s (c.bad-t.bad) (deduct d g.t (c.loss-t.loss) r.loss),
   if lo ≤ g.q ∧ g.q ≤ hi ∧ (g.q-lo)%2=0 ∧ g.q < 110 then
     pair d g.f (-800*(L:Int)^2*(g.q:Int)^2*(g.w:Int)) :: r.fee else r.fee⟩

def addon (D : Data) (count lo : Nat) (old : Option Nat) : Update :=
  ⟨((D.bank.poly.drop count).take (lo/2-count)).map (fun z => pair (dim D) z exponentP),
    match old with | none => [pair (dim D) D.bank.middle (100*(D.mid:Int))] | some _ => [],
    [], if lo == 0 then [pair (dim D) one 1000] else []⟩

def required (D : Data) (count : Nat) (old : Option Nat) (lo hi : Nat) : Update :=
  D.bank.groups.foldr (up (dim D) D.L lo hi old) (addon D count lo old)

def equalDuo (x y : Duo) : Bool := Nat.beq x.1 y.1 && Nat.beq x.2 y.2

def compare (r s : Update) : Bool :=
  r.main.isEqv s.main equalDuo && r.east.isEqv s.east equalDuo &&
  r.loss.isEqv s.loss equalDuo && r.fee.isEqv s.fee equalDuo

def linked (D : Data) (next count : Nat) (old : Option Nat) (p : Plan) : Bool :=
  p.lo == next && Nat.ble p.lo p.hi && Nat.ble p.hi (D.L - 1) &&
    (p.hi-p.lo)%2 == 0 && compare p.change (required D count old p.lo p.hi)

def chain (D : Data) (ps : List Plan) : Nat → Nat → Option Nat → Bool :=
  List.rec (motive:=fun _ => Nat → Nat → Option Nat → Bool)
    (fun next _ _ => Nat.ble D.L next)
    (fun p _ rest next count old =>
      linked D next count old p && rest (p.hi+2) (p.lo/2) (some p.hi)) ps

def links (D : Data) (ps : List Plan) := chain D ps D.p 0 none

/-- Input rows for the two continuous integral forms. 512 frequencies
per parity are stored, independently of the degree of the application. -/
abbrev Integrals := Nat → Nat → Baseline

def firstBits (d : Nat) (z : Int) : Int :=
  let s := Nat.shiftLeft (ones 512) 208
  let r := Nat.shiftLeft (ones d) 208
  (Nat.land (z + (s:Int)).toNat (Nat.sub (Nat.shiftLeft 1 (Nat.mul 256 d)) 1) : Int) - r

def base (T : Integrals) (D : Data) (u : Nat) : Baseline :=
  let f := T D.p u
  ⟨firstBits (dim D) f.main * D.margin,firstBits (dim D) f.east * D.margin⟩

structure Passed (T : Integrals) (D : Data) (ps : List Plan) : Prop where
  form : groupFit (dim D) ps = true
  same : links D ps = true
  all : totalRows (dim D) (base T D) ps

def Witness (T : Integrals) (D : Data) := ∃ ps, Passed T D ps

end
end SphericalDesigns.Dense

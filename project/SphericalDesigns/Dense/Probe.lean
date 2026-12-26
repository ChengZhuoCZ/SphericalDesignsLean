import SphericalDesigns.Dense.Rule

/-! Integer checks for the actual initial positions and for all
columns used in the parity-reduced matrices. -/
namespace SphericalDesigns.Dense
noncomputable section
set_option maxRecDepth 32768

def U : Int := 2^110

structure Beam where
  x : Int
  u : Int
  inv : Int
  ca : Int
  sa : Int
  cb : Int
  sb : Int

def Beam.C (a : Beam) (p : Nat) := if p = 0 then a.ca else a.cb
def Beam.S (a : Beam) (p : Nat) := if p = 0 then a.sa else a.sb

def dark : Beam := ⟨0,0,0,0,0,0,0⟩

structure Spot where
  q : Nat
  w : Nat
  a : Beam
  other : Beam

def Spot.b (g : Spot) := if g.q = 13 then dark else g.other
def Spot.last (g : Spot) := if g.q = 13 then g.a else g.other
def Spot.count (g : Spot) := if g.q = 13 then g.q else 2*g.q
def Spot.cost (g : Spot) := if g.q < 110 then 10^12/g.w+1 else 0

structure Chart where
  L : Nat
  mid : Nat
  margin : Nat
  r : Nat
  spots : List Spot

def cut (d s n : Nat) (z : Int) : Int :=
  (Nat.land (band n) (Nat.shiftRight (z+(stripe d:Int)).toNat (Nat.mul 256 s)) : Int) -
    stripe n

def init1 (d : Nat) (z : Int) := cut d 0 1 z
def head1 (d : Nat) (z : Int) := cut d 0 (d-1) z
def tail1 (d : Nat) (z : Int) := cut d 1 (d-1) z

def place (L q : Nat) (a : Beam) :=
  decide (0 < a.x ∧ a.x < U ∧ U ≤ 256*a.u ∧ a.u ≤ U ∧
    0 < a.inv ∧ a.inv ≤ 256*U ∧
    -(2*U) ≤ a.x*a.x+a.u*a.u-U*U ∧ a.x*a.x+a.u*a.u-U*U ≤ 2*U ∧
    -(256*U) ≤ a.u*a.inv-U*U ∧ a.u*a.inv-U*U ≤ 256*U ∧
    4*(L:Int)*a.u ≥ (q:Int)*U+2^40 ∧ 142*(L:Int)*a.u+2^40 ≤ 100*(q:Int)*U ∧
    (L:Int)*a.x ≥ 2*U)

def checkSpot (L : Nat) (g : Spot) :=
  decide ((g.q=13 ∨ 15 ≤ g.q) ∧ g.q < 2048 ∧ (g.q < 110 → 0 < g.w)) &&
  place L g.q g.a &&
  (if g.q = 13 then true else place L g.q g.other && decide (g.other.x ≤ g.a.x))

def ordered (L : Nat) (gs : List Spot) : Bool :=
  List.rec (motive:=fun _ => Bool) true (fun g xs rest =>
    checkSpot L g && (match xs with
      | [] => true
      | h::_ => decide (L*(g.last.x-h.a.x) ≥ h.a.u + 2^40)) && rest) gs

def fitsRadius (A : Chart) : Bool :=
  let s := (A.spots.map Spot.cost).sum
  let e := 300000 + 217*A.r^2
  decide (100*A.L^2*e^2 + A.margin*s*10^6 ≤ A.margin*A.r^2*10^12)

def chartOk (A : Chart) : Bool :=
  decide (127 ≤ A.L ∧ A.L ≤ 999 ∧ 2*A.L ≤ A.mid ∧ A.mid ≤ 4*A.L ∧
    0 < A.r ∧ A.r ≤ 150 ∧ 0 < A.margin ∧ A.spots.length ≤ 271 ∧
    2*(A.spots.map Spot.count).sum + A.mid = A.L^2) &&
    ordered A.L A.spots && fitsRadius A

def beamOk (d p : Nat) (a : Beam) : Bool :=
  let C := a.C p
  let S := a.S p
  let c := (2*a.x*a.x)/U-U
  let s := (2*a.x*a.u)/U
  limit d 111 C && limit d 111 S &&
  decide (init1 d C = (if p = 0 then U else a.x) ∧
    init1 d S = (if p = 0 then 0 else a.u)) &&
  limit (d-1) 115 (U*tail1 d C-(c*head1 d C-s*head1 d S)) &&
  limit (d-1) 115 (U*tail1 d S-(s*head1 d C+c*head1 d S))

def Beam.F (a : Beam) (p : Nat) := if p = 0 then a.C p else a.S p
def Beam.V (a : Beam) (p : Nat) := if p = 0 then a.S p else a.C p
def Beam.H (a : Beam) (p : Nat) := a.inv*a.F p
def derivWord (d p : Nat) (x : Int) := 2*indexWord d 9 113 x + (p:Int)*x

def samplesOk (d p : Nat) (g : Spot) (t : Site) : Bool :=
  decide (t.q = g.q ∧ t.w = g.w) &&
  beamOk d p g.a && (if g.q = 13 then true else beamOk d p g.other) &&
  limit d 29 (2^28*t.a - derivWord d p (g.a.V p+g.b.V p)) &&
  limit d 29 (2^28*t.b - derivWord d p (g.a.V p-g.b.V p)) &&
  limit d 139 (2^138*t.s - (g.a.H p+g.b.H p)) &&
  limit d 139 (2^138*t.t - (g.a.H p-g.b.H p)) &&
  (if g.q < 110 then limit d 29 (2^28*t.f - (g.a.F p-g.b.F p)) else t.f == 0)

def midOk (d : Nat) (z : Int) : Bool :=
  decide (init1 d z = one ∧ head1 d z + tail1 d z = 0)

/-- Weighted forward differences.  The edge to the left of frequency
zero (resp. one) is handled by even (resp. odd) reflection. -/
def flux (d p : Nat) (z : Int) :=
  let n := d-1
  let t := head1 d z-tail1 d z
  let q := (n:Int)*t-indexWord n 9 86 t
  ((d+p:Int)*q + indexWord n 9 98 q)

def wall (d p : Nat) (z : Int) :=
  let a := init1 d z
  let b := if p = 0 then cut d 1 1 z else -a
  ((d-1+p:Nat):Int)*d*(b-a)

def polyOk (d p j : Nat) (z : Int) :=
  let s : Int := 2*(j:Int)+p
  let u := flux d p z
  limit d 22 (u-(2^256*u+wall d p z)-s*(s+1)*z)

def polynomialOk (d p : Nat) (ys : List Int) :=
  List.rec (motive:=fun _ => Nat → Bool) (fun _ => true)
    (fun z _ rest j => polyOk d p j z && rest (j+1)) ys 0

def zonal (g : Spot) := 2*(g.q:Int)*(g.a.ca+g.b.ca)

def zonalOk (A : Chart) (D : Data) : Bool :=
  let z := (A.spots.map zonal).sum + (A.mid:Int)*2^28*D.bank.middle
  let m := firstBits (dim D) (pull cosData 512)
  limit (dim D) 131 (2^54*z-2*(A.L:Int)^2*m)

def agree (d p : Nat) (gs : List Spot) : List Site → Bool :=
  List.rec (motive:=fun _ => List Site → Bool)
    (fun ys => ys.isEmpty)
    (fun g _ rest ys => match ys with
      | [] => false
      | t::ts => samplesOk d p g t && rest ts) gs

def matchesChart (A : Chart) (p : Nat) (D : Data) :=
  decide (D.L = A.L ∧ D.p = p ∧ D.mid = A.mid ∧ D.margin = A.margin) &&
  midOk (dim D) D.bank.middle &&
  agree (dim D) p A.spots D.bank.groups

def singletonFirst (ps : List Plan) := match ps with
  | [] => false
  | p::_ => p.hi == 0

def spotBounds (d : Nat) (g : Site) :=
  Nat.ble 13 g.q && Nat.ble g.q 2047 && Nat.ble g.w (2^18) &&
    limit d 94 g.a && limit d 94 g.b && limit d 94 g.s && limit d 94 g.t && limit d 84 g.f

def dataBounds (D : Data) :=
  Nat.ble 127 D.L && Nat.ble D.L 999 && Nat.ble D.p 1 && Nat.ble D.mid 4096 &&
  Nat.ble D.margin (2^18) && Nat.ble D.bank.groups.length 271 &&
  Nat.ble D.bank.poly.length 512 && limit (dim D) 83 D.bank.middle &&
    D.bank.groups.all (spotBounds (dim D)) && D.bank.poly.all (limit (dim D) 83)


structure Ready (A : Chart) (E O : Data) (ps : List Plan) : Prop where
  geo : chartOk A = true
  even : dataBounds E = true
  odd : dataBounds O = true
  eSamples : matchesChart A 0 E = true
  oSamples : matchesChart A 1 O = true
  eBasis : polynomialOk (dim E) 0 E.bank.poly = true
  oBasis : polynomialOk (dim O) 1 O.bank.poly = true
  bands : zonalOk A E = true
  first : singletonFirst ps = true
  e : Passed integralTable E ps
  o : Witness integralTable O

def Completed (L : Nat) :=
  ∃ A E O ps, A.L = L ∧ Ready A E O ps

end
end SphericalDesigns.Dense

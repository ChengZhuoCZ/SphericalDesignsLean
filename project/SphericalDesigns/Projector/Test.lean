import SphericalDesigns.Projector.Column

/-! Integer acceptance test for one projected coordinate.
Rows have scale 10^10, multiplier coefficients 10^11 and all packed
source values 10^9. The common denominator is 10^30. -/
namespace SphericalDesigns.Construction.Projector
open Finset Multipliers Stencil SphericalDesigns.VerifiedDot Arc
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

structure Band where
  mid : ℕ
  rad : ℕ

structure Limits where
  source : ℕ → Band
  body : Bool → Band
  A : ℕ
  B : ℕ
  target : ℤ
  span : ℤ

def tol (s : Bool) (j : ℕ) : ℤ :=
  if 128 ≤ j then 10^6 else if s then (if j=0 then 3*10^9 else 25*10^7) else 16*10^9

def Goal.bound (g : Goal) : ℤ :=
  match g with
  | .exterior s j => tol s j.val
  | .pulse => 860*10^9
  | .inner _ _ => 3*10^9

def endpoints (i : Fin 26) (g : Goal) : ℤ × ℤ :=
  match g with
  | .inner s j =>
      let w := sourceBox i j.val
      if s then (w.xl*1000,w.xu*1000)
      else if j.val = 0 then (-g.bound,g.bound) else (w.yl*1000,w.yu*1000)
  | _ => (-g.bound,g.bound)

def bill (x : ℤ) (b : Band) : ℤ × ℤ := (sumProd x b.mid, sumMag x b.rad)

def addPair (a b : ℤ × ℤ) := (a.1+b.1,a.2+b.2)
def spend (f : ℕ → ℤ × ℤ) : ℕ → ℤ × ℤ
  | 0 => (0,0)
  | k+1 => addPair (spend f k) (f k)

def physical (T : Bank) (W : Limits) (g : Goal) (q : Row) :=
  spend (fun k => bill (coefWord q g T k) (W.source k)) 18

def cost (T : Bank) (W : Limits) (g : Goal) (q : Row) : ℤ × ℤ :=
  let v := physical T W g q
  let a := bill (vectorWord q g true) (W.body true)
  let b := bill (vectorWord q g false) (W.body false)
  let r := |sumProd (coefWord q g T 0) W.A| + |sumProd (coefWord q g T 0) W.B|
  (v.1 + 10^11*(a.1+b.1-q.t*W.target),
   v.2 + 10^11*(a.2+b.2+|q.t| *W.span) + r + |pulseTerm q g T| *(860*10^9))

def Accept (i : Fin 26) (T : Bank) (W : Limits) (g : Goal) (q : Row) :=
  let v := cost T W g q
  let e := endpoints i g
  Safe q ∧ e.1*10^21 < v.1-v.2 ∧ v.1+v.2 < e.2*10^21
instance (i : Fin 26) (T : Bank) (W : Limits) (g : Goal) (q : Row) :
    Decidable (Accept i T W g q) := by unfold Accept;dsimp only;infer_instance

def Placed (i : Fin 26) (T : Bank) (W : Limits) :=
  ∀ g, ∃ q, Accept i T W g q

lemma spend_eq (f : ℕ → ℤ × ℤ) (n : ℕ) :
    spend f n = (∑ i ∈ range n, (f i).1, ∑ i ∈ range n, (f i).2) := by
  induction n with
  | zero => simp [spend]
  | succ n h => simp only [spend,h,addPair,sum_range_succ]

end SphericalDesigns.Construction.Projector

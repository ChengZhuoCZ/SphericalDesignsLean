import SphericalDesigns.Forcing.Polynomial

namespace SphericalDesigns.Construction.Forcing
open Real SphereCert.Support BoxFFT Counts Transition.Geom Projector
open SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1700000
set_option maxRecDepth 65536

def rate (d k : ℕ) : ℚ :=
  let a := if d=0 then (13:ℚ)/100 else if d=1 then 6/100 else if d=2 then 4/100 else 25/1000
  let t := Raw.threshold d
  a*t^k/k.factorial + if k=0 then 0 else (t+85/1000)^(k-1)/(2*(k-1).factorial)

def skew (d k : ℕ) : ℚ := if d = 40 ∧ 3 ≤ k then ((k:ℚ)+2)*(62/100)^k/k.factorial else 0
def charge (d k : ℕ) : ℚ := rate d (k-1)*(85/1000)^2 + skew d k
def nominal (i : Fin 26) (d k : ℕ) := if k < 3 then Deficit.zero else poly i d k
def zone (i : Fin 26) (d k : ℕ) : ZBox :=
  let u := nominal i d k
  let r := (rq (charge d k)).hi
  ⟨u.lo-r,u.hi+r⟩

def contained (u : ZBox) (c r : ℤ) :=
  (c-r)*10^11 ≤ u.lo ∧ u.hi ≤ (c+r)*10^11
instance (u : ZBox) (c r : ℤ) : Decidable (contained u c r) := by unfold contained;infer_instance

def stored (W : Limits) (i : Fin 26) (d k : ℕ) :=
  contained (zone i d k) (readNum (W.source k).mid d) (readNum (W.source k).rad d)
instance (W : Limits) (i : Fin 26) (d k : ℕ) : Decidable (stored W i d k) :=
  by unfold stored;infer_instance

def Profile (i : Fin 26) (W : Limits) :=
  contained (secondScaled i 0) W.target W.span ∧
  (∀ k : Fin 15, ∀ d : Fin 129, stored W i d.val (k.val+1)) ∧
  (∀ k : Fin 15, ∀ d : Fin 128,
    readNum (W.source (k.val+1)).mid (128+d.val) = readNum (W.source (k.val+1)).mid 128 ∧
    readNum (W.source (k.val+1)).rad (128+d.val) = readNum (W.source (k.val+1)).rad 128)

instance (i : Fin 26) (W : Limits) : Decidable (Profile i W) := by unfold Profile; infer_instance

lemma contained.width {u : ZBox} {c r : ℤ} {x : ℝ} (h : contained u c r)
    (w : u.Holds B x) : |10^9*x-c| ≤ (r:ℝ) := by
  have a : ((c:ℝ)-r)*10^11 ≤ u.lo := by exact_mod_cast h.1
  have b : (u.hi:ℝ) ≤ ((c:ℝ)+r)*10^11 := by exact_mod_cast h.2
  norm_num only [ZBox.Holds,B,precision,Int.cast_natCast,Nat.cast_pow,Nat.cast_ofNat] at w
  rw [abs_le]
  constructor <;> linarith only [a,b,w.1,w.2]

lemma rate_eq (d k : ℕ) : (rate d k:ℝ) = Motion.weight d k := by
  unfold rate Motion.weight Motion.cap Motion.κ
  split_ifs <;> push_cast <;> rfl

lemma rate_nonneg (d k : ℕ) : 0 ≤ Motion.weight d k := by
  have a := (Motion.profile d).2.2.1
  have b := (Motion.cap_range d).1
  rw [Motion.weight]; split <;> positivity

lemma zone_ok {i : Fin 26} {d k : ℕ} {x t : ℝ}
    (h : (nominal i d k).Holds B x) (z : |t-x| ≤ (charge d k:ℝ)) :
    (zone i d k).Holds B t := by
  have m := (rq_sound (charge d k)).2
  have v := mul_le_mul_of_nonneg_left z (show 0 ≤ (B:ℝ) by exact_mod_cast bpos.le)
  rw [←abs_of_nonneg (show 0 ≤ (B:ℝ) by exact_mod_cast bpos.le),← abs_mul] at v
  rw [abs_le] at v
  rw [abs_of_nonneg (show 0 ≤ (B:ℝ) by exact_mod_cast bpos.le)] at v
  simp only [zone,ZBox.Holds,Int.cast_sub,Int.cast_add]
  constructor <;> linarith only [h.1,h.2,m,v.1,v.2]

end
end SphericalDesigns.Construction.Forcing

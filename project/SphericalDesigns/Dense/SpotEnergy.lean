import SphericalDesigns.Dense.Field
import SphericalDesigns.Dense.Seed

/-! Angular and radial estimates in the same units, one spot at a
time. Every first multiple is charged to precisely one order. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open Construction.Latitude.PhysicalMass954.BoxCert (polygonAngle)
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
variable {t L : ℕ} {g : Spot} {a : Beam}

def Beam.spectrum (a : Beam) (y : Rows t) (b : Bool) : Spectrum t := fun m =>
  a.coef m (Width m) (coefficients y m) b

lemma Beam.live_spectrum {q : ℕ} (f : Foot L q a) (y : Rows t) (b : Bool) :
    a.spectrum y b = profile y a.angle b := by
  funext m;cases b <;> simp only [Beam.spectrum,Beam.coef,f.apply,profile,if_true,
    Bool.false_eq_true,if_false]

lemma Beam.zero (a : Beam) (y : Rows t) : a.spectrum y false 0=0 := by
  simp [Beam.spectrum,Beam.coef,Beam.constAt,Eval]

def fee (g : Spot) (y : Rows t) :=
  ∑ m : Fin (t+1), g.primary m (Width m) (coefficients y m)

lemma fee_sq (g : Spot) (y : Rows t) :
    fee g y ^ 2 = ∑ m : Fin (t+1), g.primary m (Width m) (coefficients y m)^2 := by
  by_cases r : g.q < t+1
  · let j : Fin (t+1) := ⟨g.q,r⟩
    have u (m : Fin (t+1)) (e : m≠j) : g.primary m (Width m) (coefficients y m)=0 :=
      if_neg fun v => e (Fin.ext v.1)
    rw [fee,sum_eq_single_of_mem j (mem_univ _) (fun m _ => u m),
      sum_eq_single_of_mem j (mem_univ _) (fun m _ e => by rw [u m e];norm_num)]
  · have u (m : Fin (t+1)) : g.primary m (Width m) (coefficients y m)=0 :=
      if_neg fun v => by omega
    simp [fee,u]

def award (g : Spot) (y : Rows t) (b : Bool) (m : Fin (t+1)) :=
  g.award m (Width m) (coefficients y m) b

def directionSq (y : Rows t) (b : Bool) (θ φ : ℝ) := evaluate y θ φ b ^ 2
def power (y : Rows t) (θ φ : ℝ) := directionSq y true θ φ+directionSq y false θ φ

lemma energy_b (v : Placed L g) (y : Rows t) (b : Bool) :
    energy g.q (1/2) b (g.b.spectrum y b) =
    ∑ i : Fin g.p, directionSq y b g.b.angle (polygonAngle g.p (1/2) i) := by
  by_cases s : g.q=13
  · have e : g.b.spectrum y b = fun _ => 0 := by
      funext m;simp [Spot.b,s,Beam.spectrum,Beam.coef,Beam.constAt,dark]
    rw [e,show g.p=0 from if_pos s];simp [energy,series]
  · have f : Foot L g.q g.b := by rw [Spot.b,if_neg s];exact v.snd s
    rw [Beam.live_spectrum f,show g.p=g.q from if_neg s]
    rfl

lemma angular_spot (v : Placed L g) (y : Rows t) (b : Bool) :
    (∑ m, award g y b m) ≤ 2*pairTotal g (directionSq y b) := by
  have h := angular v.qp b (g.a.spectrum y b) (g.b.spectrum y b)
    (by intro e;subst b;exact Beam.zero ..) (by intro e;subst b;exact Beam.zero ..)
  rw [Beam.live_spectrum v.fst,energy_b v] at h
  unfold award Spot.award
  change (∑ m : Fin (t+1), packet g.q m b (g.a.spectrum y b m) (g.b.spectrum y b m)) ≤ _
  rw [Beam.live_spectrum v.fst]
  exact h

lemma pair_add {M : Type*} [AddCommMonoid M] (g : Spot) (f h : ℝ → ℝ → M) :
    pairTotal g (fun x y => f x y+h x y) = pairTotal g f+pairTotal g h := by
  simp only [pairTotal,sum_add_distrib];rw [add_add_add_comm]

lemma power_spot (v : Placed L g) (y : Rows t) :
    (∑ m, (award g y true m+award g y false m)) ≤
      pairTotal g (power y)+pairTotal g (power y) := by
  unfold power;rw [pair_add,sum_add_distrib]
  linarith only [angular_spot v y true,angular_spot v y false]

lemma power_flip (y : Rows t) (θ φ : ℝ) : power y (π-θ) φ = power y θ φ := by
  simp only [power,directionSq,(evaluate_flip y θ φ).1,(evaluate_flip y θ φ).2,neg_sq]

end
end SphericalDesigns.Dense

import SphericalDesigns.Bridge.Period

/-! The three families of real, absolutely summable multiplier columns. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude Kernel Operator SphericalDesigns.Wind
open BoxFFT.Conjugation
noncomputable section
set_option maxHeartbeats 1800000

def coeffs (g : Bool → ℝ → ℂ) : Coeff := fun s => physCoeff (g s)
def symbol (g : Bool → ℝ → ℂ) (x : ℝ) : Pair := fun s => blendF (g s) x
def Decay (c : Coeff) (M : ℝ) := ∀ s k, k ≠ 0 → ‖c s k‖ ≤ M/|(k:ℝ)|^12

lemma of_decay {g : Bool → ℝ → ℂ} {M : ℝ} (cont : ∀ s, Continuous (g s))
    (sym : ∀ s, Hermitian (blendF (g s))) (h : Decay (coeffs g) M) :
    Series (coeffs g) (symbol g) where
  absSum s := absolute (h s)
  real s := physical_real (cont s) (sym s)
  series s _ hs := symbol_series _ (cont s) (absolute (h s)) hs

lemma from_chain {g : ℝ → ℂ} {f : Jets} {A d : ℝ} (id : ∀ x, f 0 x = g x)
    (hc : chain f) (bound : ∀ {l : ℤ}, l ≠ 0 →
      ‖combined l (pieces f 0)‖ ≤ A*shapeR d/(2*π*|(l:ℝ)|)^12)
    (k : ℤ) (hk : k ≠ 0) : ‖physCoeff g k‖ ≤ tailM A d/|(k:ℝ)|^12 := by
  rw [physCoeff,←funext id,glued_coeff hc]
  refine (bound (neg_ne_zero.mpr hk)).trans_eq ?_
  rw [Int.cast_neg,abs_neg,mul_pow,tailM]
  ring

def exteriorFn (a : ℝ) (c : Bool) (s : Bool) := exteriorActual s c a
def request (a : ℝ) (g : ℝ → ℂ) (s : Bool) (x : ℝ) := component s (pairAt a x g)
def massFn (a h : ℝ) := request a (massSource a h)
def powerFn (a : ℝ) (b : ℕ) := request a (Kernel.source b)

lemma request_pair (a : ℝ) (g : ℝ → ℂ) (x : ℝ) (s : Bool) :
    symbol (request a g) x s = component s (kernelPair a x g) := by
  cases s <;> rfl

lemma power_coeff (a : ℝ) (b : ℕ) (s : Bool) (k : ℤ) :
    coeffs (powerFn a b) s k = actualCoefficient s b a (-k) := by
  unfold coeffs physCoeff Operator.coeff actualCoefficient
  have e := funext (fun x => request_pair a (Kernel.source b) x s)
  exact congrArg (coef (-k) (-(1/2)) (1/2)) e

variable {L n : ℕ} {i : Fin 26}

theorem exterior_decay_bound (g : Grid L n i) (c : Bool) :
    Decay (coeffs (exteriorFn (ratio L n) c)) (tailM 8 5) := by
  obtain ⟨p,u,_,d⟩ := params g
  intro s
  exact from_chain (fun x => exterior_ident s c _ x (by linarith only [d]))
    (exterior_chain s c _) (exterior_decay s c p.le u d)

theorem exterior_series (g : Grid L n i) (c : Bool) :
    Series (coeffs (exteriorFn (ratio L n) c)) (symbol (exteriorFn (ratio L n) c)) := by
  obtain ⟨p,u,_,d⟩ := params g
  exact of_decay (fun s => (exterior_accurate s c p.le u d).choose)
    (fun s => (actual_hermitian s c 0 (a:=ratio L n) (h:=0) (by linarith only [d])).1)
    (exterior_decay_bound g c)

theorem mass_decay_bound (g : Grid L n i) :
    Decay (coeffs (massFn (ratio L n) (mesh L (2*n+1)))) (tailM 24 (15/2)) := by
  obtain ⟨p,u,_,d⟩ := params g
  intro s
  exact from_chain (mass_ident s p _) (mass_chain s _ _)
    (mass_decay s p.le u g.mesh_product.1.le (by linarith only [g.spacing.2]) d)

theorem mass_series (g : Grid L n i) :
    Series (coeffs (massFn (ratio L n) (mesh L (2*n+1))))
      (symbol (massFn (ratio L n) (mesh L (2*n+1)))) := by
  obtain ⟨p,u,_,d⟩ := params g
  exact of_decay
    (fun s => (mass_accurate s p u g.mesh_product.1.le (by linarith only [g.spacing.2]) d).choose)
    (fun s => (actual_hermitian s true 0 (a:=ratio L n) (h:=mesh L (2*n+1))
      (by linarith only [d])).2.1) (mass_decay_bound g)

theorem power_decay (g : Grid L n i) (b : ℕ) :
    Decay (coeffs (powerFn (ratio L n) b)) (Beta.Mhat (b+1):ℝ) := by
  obtain ⟨p,u,_,d⟩ := params g
  intro s k hk
  rw [power_coeff]
  exact ((physical_bounds s b p.le u d (-k)).2 (neg_ne_zero.mpr hk)).trans_eq
    (by rw [Int.cast_neg,abs_neg])

theorem power_series (g : Grid L n i) (b : ℕ) :
    Series (coeffs (powerFn (ratio L n) b)) (symbol (powerFn (ratio L n) b)) := by
  obtain ⟨p,u,_,d⟩ := params g
  apply of_decay _ _ (power_decay g b)
  · intro s
    change Continuous (fun x => component s (pairAt _ x _))
    rw [←funext (base_ident s b (ratio L n))]
    exact cont_jet (at_chain s b (ratio L n)) _
  · exact fun s => (actual_hermitian s true b (a:=ratio L n) (h:=0) (by linarith only [d])).2.2

end
end SphericalDesigns.Construction.Bridge


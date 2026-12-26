import SphericalDesigns.Dense.OffAxis

/-! Exact evaluation on one regular polygon. The zero order is treated
separately because it will be tested against the area measure. -/
namespace SphericalDesigns.Dense
open Real Finset Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 2300000
set_option maxRecDepth 8192
open Construction
open Construction.Latitude.PhysicalMass954.BoxCert (sparseSource ringSourceAll polygonAngle anchorAngle)
variable {t q L : ℕ} {a : Beam} {g : Spot} {A : Chart}

def axis (y : Rows t) (θ : ℝ) := channel 0 (Width (0:Fin (t+1))) (coefficients y 0) θ
def oneOrder (y : Rows t) (θ φ : ℝ) (m : Fin (t+1)) :=
  ∑ k : Offset m, coefficients y m k * realTest m k (latlon θ φ)
def swing (y : Rows t) (θ φ : ℝ) :=
  ∑ m : Fin (t+1), if m.val=0 then 0 else oneOrder y θ φ m

lemma one_eq (y : Rows t) (θ φ : ℝ) (m : Fin (t+1)) :
    oneOrder y θ φ m = trig true m φ * channel m (Width m) (coefficients y m) θ := by
  simp only [oneOrder,real_latlon,channel,mul_sum]
  exact sum_congr rfl fun _ _ => by ring

lemma swing_flip (y : Rows t) (θ φ : ℝ) : swing y (π-θ) φ = swing y θ φ := by
  simp only [swing,one_eq,(even_coeff y _).flip]

lemma split_test (y : Rows t) (θ φ : ℝ) :
    ⟪y,observation t (latlon θ φ)⟫ = axis y θ + swing y θ φ := by
  rw [inner_channels _ _ (fun m k => realTest m k (latlon θ φ)) (fun i => observe_mode ..)]
  change (∑ m, oneOrder y θ φ m) = _
  rw [swing,Fin.sum_univ_succ,Fin.sum_univ_succ]
  simp only [Fin.val_zero,if_true,Fin.val_succ,Nat.succ_ne_zero,if_false,zero_add]
  rw [one_eq];simp [trig,realModeNorm,axis]

lemma ring_eq (q : ℕ) (θ s : ℝ) (y : Rows t) (m : Fin (t+1)) :
    (∑ i : Fin q, if m.val=0 then 0 else oneOrder y θ (polygonAngle q s i) m) =
      ∑ k : Offset m, coefficients y m k * (if m.val=0 then 0 else (sparseSource q m k θ s).re) := by
  by_cases h : m.val=0
  · simp [h]
  simp only [if_neg h,oneOrder,realTest]
  rw [sum_comm]
  exact sum_congr rfl fun k _ => by rw [←mul_sum,←Complex.re_sum,ringSourceAll]

def lead (q : ℕ) (θ s : ℝ) (m k : ℕ) :=
  if m=q ∧ q<110 then √2*q*(phase q (anchorAngle q s)).re*radialCol m k θ else 0

lemma break_mode (p : 13≤q) (θ s : ℝ) (m k : ℕ) :
    (if m=0 then 0 else (sparseSource q m k θ s).re) = lead q θ s m k + offMode q θ s m k := by
  have u : Aliases.retained (zone q) q m ↔ m=q ∧ q<110 := by
    unfold Aliases.retained zone;split <;> omega
  by_cases e : m=q ∧ q<110
  · obtain ⟨rfl,l⟩ := e
    have h : m≠0 := by omega
    simp only [offMode,if_neg h,Aliases.tail,u,l,and_true,if_true,Complex.zero_re,lead,
      add_zero,sparseSource,if_pos (dvd_refl _),measured_latlon,realModeNorm,Complex.mul_re,
      Complex.ofReal_re,Complex.ofReal_im,Complex.natCast_re,Complex.natCast_im]
    ring
  · simp only [offMode,lead,Aliases.tail,u,if_neg e,Nat.add_sub_cancel_left,zero_add]

def prominent (q : ℕ) (a : Beam) (s : ℝ) (y : Rows t) (m : Fin (t+1)) :=
  if m.val=q ∧ q<110 then
    √2*q*(phase q (anchorAngle q s)).re*a.raw m (Width m) (coefficients y m) else 0

lemma lead_sum (p : Foot L q a) (y : Rows t) (s : ℝ) (m : Fin (t+1)) :
    ∑ k : Offset m, coefficients y m k * lead q a.angle s m k = prominent q a s y m := by
  unfold prominent lead
  by_cases e : m.val=q ∧ q<110
  · simp only [if_pos e,Beam.raw,p.apply,channel,mul_sum]
    exact sum_congr rfl fun k _ => by ring
  · simp [e]

theorem swing_ring (p : Foot (t+1) q a) (l : t+1≤999) (w : 13≤q) (s : ℝ) (y : Rows t) :
    (∑ i : Fin q, swing y a.angle (polygonAngle q s i)) ≤
      (∑ m, prominent q a s y m)+16/10^8*‖y‖ := by
  unfold swing;rw [sum_comm]
  simp_rw [ring_eq,break_mode w,mul_add,sum_add_distrib,lead_sum p]
  exact add_le_add le_rfl (tail_price p l w s y)

end
end SphericalDesigns.Dense


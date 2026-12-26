import SphericalDesigns.Bessel.Bound
import SphericalDesigns.Low.Poles

/-! Derivation of the frequency functional from the smooth physical
azimuthal component at either pole. Frequencies are divided by B so that
the entire support is contained in [-1,1]. -/
namespace SphericalDesigns.Construction.Bessel
open Real Finset MeridianFourier Transition Low
noncomputable section
set_option maxHeartbeats 1000000

def B : ℝ := (inflation:ℝ)
def gap (L n : ℕ) : ℝ := β L n / (L * B)

lemma B_pos : 0 < B := inf_pos

lemma band_eval (d x : ℝ) (j : ℕ) (b : Bool) :
    band d j (fun s => wave b (x*s)) = 2*d*sinc (d*x)*wave b ((j:ℝ)*d*x) := by
  by_cases z : x = 0
  · subst x
    simp only [zero_mul,mul_zero,sinc_zero,mul_one,band_const]
  by_cases p : d = 0
  · simp [p,band]
  rw [band,intervalIntegral.integral_comp_mul_left (wave b) z,smul_eq_mul,
    sinc_of_ne_zero (mul_ne_zero p z)]
  rw [show x*((j+1)*d) = (j:ℝ)*d*x + d*x by ring,
    show x*((j-1)*d) = (j:ℝ)*d*x - d*x by ring]
  cases b
  · simp only [wave,Bool.false_eq_true,if_false,integral_cos,sin_sub,sin_add]
    field_simp
    ring
  · simp only [wave,if_true,integral_sin,cos_sub,cos_add]
    field_simp
    ring

variable {L n k m : ℕ} {row : Fin 26}

lemma gap_pos (g : Counts.Grid L n row) : 0 < gap L n :=
  div_pos (beta g).1 (mul_pos g.positive B_pos)

lemma gap_width (g : Counts.Grid L n row) : (L:ℝ)*gap L n ≤ 1 := by
  have p := g.positive
  have q := B_pos
  have r : β L n ≤ B := (beta g).2.1
  rw [gap,←mul_div_assoc,div_le_iff₀ (by positivity),one_mul]
  exact mul_le_mul_of_nonneg_left r p.le

lemma moment_wave (g : Counts.Grid L n row) (b : Bool) (A : ℕ → ℝ) (x : ℝ) :
    moment (gap L n) L A (fun s => wave b (B*x*s)) =
      sinc (β L n*x/L) * profile b L L A (β L n*x) := by
  have h : gap L n*(B*x) = β L n*x/L := by
    have := B_pos
    have := g.positive
    unfold gap
    field_simp
  have u (j : ℕ) : (j:ℝ)*gap L n*(B*x) = j/L*(β L n*x) := by rw [mul_assoc,h]; ring
  have p := gap_pos g
  rw [moment,profile,mul_sum]
  apply sum_congr rfl
  intro j _
  rw [band_eval,h,u,mul_assoc (2*gap L n),mul_div_cancel_left₀ _ (by positivity)]
  ring

def reflected (b : Bool) (A : ℕ → ℝ) (j : ℕ) : ℝ :=
  A j * (if b then -cos ((j:ℝ)*π) else cos ((j:ℝ)*π))

lemma reflect (lp : 0 < (L:ℝ)) (b : Bool) (A : ℕ → ℝ) (y : ℝ) :
    profile b L L (reflected b A) y = profile b L L A (π*L-y) := by
  unfold profile
  apply sum_congr rfl
  intro j _
  rw [show (j:ℝ)/L*(π*L-y) = j*π-j/L*y by field_simp]
  cases b <;> simp [reflected,wave,cos_sub,sin_sub,sin_nat_mul_pi] <;> ring

lemma east_profile (top : m+1+k < L) (v : Fin (k+1) → ℝ) (s : Bool) :
    ∃ A : ℕ → ℝ, (sineParity m = true → A 0 = 0) ∧
      ∀ y, profile (sineParity m) L L A y = comp m L v true (turn L s y) := by
  obtain ⟨A,a,h⟩ := component_band top v true
  cases s
  · exact ⟨A,a,fun y => congrFun h.symm y⟩
  · have lp : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
    exact ⟨reflected (sineParity m) A,fun e => by simp [reflected,a e],
      fun y => (reflect lp _ _ y).trans (congrFun h.symm _)⟩

def size (L n : ℕ) (A : ℕ → ℝ) : ℝ := 2*π/B * budget (gap L n) L A

lemma size_eq (g : Counts.Grid L n row) (b : Bool) (A : ℕ → ℝ)
    (z : b = true → A 0 = 0) :
    size L n A = 2/(β L n) * allY L (fun y => profile b L L A y ^ 2) := by
  have p := g.positive
  have q := (beta g).1
  have u := B_pos
  rw [size,budget_exact (by exact_mod_cast p : 0 < L) b A z (gap_pos g),gap]
  field_simp

lemma size_pos (g : Counts.Grid L n row) (A : ℕ → ℝ) : 0 ≤ size L n A :=
  mul_nonneg (div_nonneg (by positivity) B_pos.le) (budget_pos (gap_pos g) L A)

lemma reflected_all (L : ℕ) (s : Bool) (f : ℝ → ℝ) :
    allY L (fun y => f (turn L s y)) = allY L f := by
  cases s
  · rfl
  · simp only [allY,turn,ite_true,intervalIntegral.integral_comp_sub_left,sub_self,sub_zero]

structure Spectrum (m L n : ℕ) (v : Fin (k+1) → ℝ) (s : Bool) (A : ℕ → ℝ) : Prop where
  zero : sineParity m = true → A 0 = 0
  physical : ∀ y, profile (sineParity m) L L A y = comp m L v true (turn L s y)
  wave : ∀ x, moment (gap L n) L A (fun z => MeridianFourier.wave (sineParity m) (B*x*z)) =
    G m L n v s x

theorem exists_spectrum (g : Counts.Grid L n row) (top : m+1+k < L) (v : Fin (k+1) → ℝ)
    (s : Bool) : ∃ A, Spectrum m L n v s A := by
  obtain ⟨A,z,p⟩ := east_profile top v s
  refine ⟨A,z,p,fun x => ?_⟩
  rw [moment_wave g,p,G,H]

lemma Spectrum.size_bound (g : Counts.Grid L n row) (top : m+1+k < L) {v : Fin (k+1) → ℝ}
    {s : Bool} {A : ℕ → ℝ} (sp : Spectrum m L n v s A) :
    size L n A ≤ 2*(inflation:ℝ)*allY L (energy m L v) := by
  let f := fun y => comp m L v true y ^ 2
  have u := reflected_all L s f
  rw [size_eq g _ _ sp.zero]
  simp_rw [sp.physical]
  change 2/β L n*allY L (fun y => f (turn L s y)) ≤ _
  rw [u]
  have h : allY L f ≤ allY L (energy m L v) := by
    apply intervalIntegral.integral_mono_on (by positivity)
      (((comp_cont top v true).pow 2).intervalIntegrable ..) ((energy_cont top v).intervalIntegrable ..)
    exact fun _ _ => le_add_of_nonneg_left (sq_nonneg _)
  have p : 0 ≤ allY L f :=
    intervalIntegral.integral_nonneg (by positivity) fun _ _ => sq_nonneg _
  exact mul_le_mul ((div_le_iff₀ (beta g).1).mpr (by linarith only [(beta g).2.2]))
    h p (mul_nonneg (by norm_num) inf_pos.le)

end
end SphericalDesigns.Construction.Bessel

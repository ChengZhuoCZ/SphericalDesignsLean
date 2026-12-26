import SphericalDesigns.Dense.Bins

/-! Real cosine and sine channels in a signed finite Fourier sum.
Each nonzero frequency has two coefficients of modulus 1/√2. -/
namespace SphericalDesigns.Dense
open Real Finset Construction.Staggered Polar
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

abbrev Signed (t : ℕ) := Fin (t+1) ⊕ Fin t
abbrev Spectrum (t : ℕ) := Fin (t+1) → ℝ
variable {t : ℕ}

def signed : Signed t → ℤ := Sum.elim (fun m => m.val) (fun j => -(j.succ.val:ℤ))
lemma signed_inj (t : ℕ) : Function.Injective (signed (t:=t)) := by
  rintro (x|x) (y|y) h <;> simp [signed] at h ⊢ <;> omega

def scalar (b : Bool) : ℂ := ((√2:ℝ):ℂ)/2 * (if b then 1 else Complex.I)
def splitAmp (b : Bool) (x : Spectrum t) : Signed t → ℂ :=
  Sum.elim (fun m => if m=0 then x 0 else scalar b*x m)
    (fun j => conj (scalar b)*(x j.succ:ℂ))

def trig (b : Bool) (m : ℕ) (φ : ℝ) :=
  realModeNorm m * (if b then cos (m*φ) else -sin (m*φ))
def series (b : Bool) (x : Spectrum t) (φ : ℝ) := ∑ m : Fin (t+1), trig b m φ * x m

lemma scalar_sq (b : Bool) : ‖scalar b‖^2 = 1/2 := by
  cases b <;> simp [scalar,Complex.norm_I,Real.norm_eq_abs,
    abs_of_nonneg,div_pow] <;> ring

lemma zphase (m : ℤ) (φ : ℝ) :
    phaseZ m φ = (cos (m*φ):ℝ) + (sin (m*φ):ℝ)*Complex.I := by
  rw [phaseZ,Complex.exp_mul_I,←Complex.ofReal_cos,←Complex.ofReal_sin]

lemma zpos (m : ℕ) (φ : ℝ) : phase m φ = (cos (m*φ):ℝ)+(sin (m*φ):ℝ)*Complex.I := by
  simpa [phase,phaseZ] using zphase m φ

lemma combine (b : Bool) (m : ℕ) (p : m≠0) (φ x : ℝ) :
    phaseZ m φ * (scalar b*x) + phaseZ (-(m:ℤ)) φ * (conj (scalar b)*x) =
      ((trig b m φ*x:ℝ):ℂ) := by
  rw [zphase,zphase]
  apply Complex.ext <;> cases b <;> simp [scalar,trig,realModeNorm,p,map_ofNat,Complex.div_ofNat_re,Complex.div_ofNat_im] <;> ring

lemma split_output (b : Bool) (x : Spectrum t) (φ : ℝ) (a : b=false → x 0=0) :
    output signed (splitAmp b x) φ = (series b x φ:ℂ) := by
  rw [output,Fintype.sum_sum_type,Fin.sum_univ_succ,add_assoc,←sum_add_distrib,
    series,Fin.sum_univ_succ,Complex.ofReal_add,Complex.ofReal_sum]
  apply congrArg₂ (·+·)
  · cases b
    · simp [splitAmp,trig,a]
    · simp [signed,splitAmp,phaseZ,trig,realModeNorm]
  · apply sum_congr rfl;intro j _
    simp only [splitAmp,signed,Sum.elim_inl,Sum.elim_inr,Fin.succ_ne_zero,if_false]
    exact combine b j.succ.val (by simp) φ (x j.succ)

lemma split_total (b : Bool) (x : Spectrum t) : (∑ i, ‖splitAmp b x i‖^2) = ∑ m, (x m)^2 := by
  rw [Fintype.sum_sum_type,Fin.sum_univ_succ,add_assoc,←sum_add_distrib,Fin.sum_univ_succ]
  apply congrArg₂ (·+·)
  · simp [splitAmp,Real.norm_eq_abs]
  · apply sum_congr rfl;intro j _
    simp only [splitAmp,Sum.elim_inl,Sum.elim_inr,Fin.succ_ne_zero,if_false,norm_mul,
      Complex.norm_conj,Complex.norm_real,Real.norm_eq_abs,mul_pow,scalar_sq,sq_abs]
    ring

end
end SphericalDesigns.Dense

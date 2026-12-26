import SphericalDesigns.Dense.Harmonics

/-! Angular frame in the units used by the radial certificate. -/
namespace SphericalDesigns.Dense
open Real Finset Construction Construction.Staggered
open Construction.Latitude.PhysicalMass954.BoxCert (polygonAngle anchorAngle)
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1900000
set_option maxRecDepth 8192

def packet (q m : ℕ) (b : Bool) (x y : ℝ) :=
  (q:ℝ) * (cost q m b false*(x+y)^2 + cost q m b true*(x-y)^2)

variable {q t : ℕ}

lemma score_unit (q m : ℕ) (b : Bool) (x y : ℝ) (u : ℂ) :
    4*q*score q m b (u*x) (u*y) = ‖u‖^2 * packet q m b x y := by
  simp only [packet,score,←mul_add,←mul_sub,←Complex.ofReal_add,←Complex.ofReal_sub,
    norm_div,Complex.norm_ofNat,norm_mul,Complex.norm_real,Real.norm_eq_abs,div_pow,mul_pow,sq_abs]
  ring

lemma split_score (q : ℕ) (b : Bool) (x y : Spectrum t) :
    4*q*(∑ i, score q (signed i).natAbs b (splitAmp b x i) (splitAmp b y i)) =
      ∑ m : Fin (t+1), packet q m b (x m) (y m) := by
  rw [mul_sum,Fintype.sum_sum_type,Fin.sum_univ_succ,add_assoc,←sum_add_distrib,Fin.sum_univ_succ]
  apply congrArg₂ (·+·)
  · simpa [splitAmp,signed] using score_unit q 0 b (x 0) (y 0) 1
  · apply sum_congr rfl;intro i _
    simp only [splitAmp,signed,Sum.elim_inl,Sum.elim_inr,Fin.succ_ne_zero,if_false,
      Int.natAbs_neg,Int.natAbs_natCast,score_unit,Complex.norm_conj,scalar_sq]
    ring

def energy (q : ℕ) (s : ℝ) (b : Bool) (x : Spectrum t) :=
  ∑ i : Fin q, series b x (polygonAngle q s i)^2

lemma energy_split (q : ℕ) (s : ℝ) (b : Bool) (x : Spectrum t) (a : b=false → x 0=0) :
    energy q s b x = ∑ i : Fin q, ‖output signed (splitAmp b x) (polygonAngle q s i)‖^2 := by
  simp only [energy,fun φ => split_output b x φ a,Complex.norm_real,Real.norm_eq_abs,sq_abs]

theorem angular (u : 13 ≤ q) (b : Bool) (x y : Spectrum t)
    (a : b=false → x 0=0) (d : b=false → y 0=0) :
    (∑ m : Fin (t+1), packet q m b (x m) (y m)) ≤ 2*(energy q 0 b x+energy q (1/2) b y) := by
  haveI : NeZero q := ⟨by omega⟩
  have p := pair_energy u b _ (signed_inj t) 0 (splitAmp b x) (splitAmp b y)
  rw [zero_add,←energy_split _ _ _ _ a,←energy_split _ _ _ _ d] at p
  rw [←split_score]
  linarith only [p]

lemma bandwidth (i : Signed t) : |signed i| < ((t+1:ℕ):ℤ) := by
  rw [Int.abs_eq_natAbs]
  cases i <;> simp only [signed,Sum.elim_inl,Sum.elim_inr,Int.natAbs_neg,Int.natAbs_natCast] <;> omega

theorem isolated_energy (u : 2*(t+1) ≤ q) (b : Bool) (x : Spectrum t) (a : b=false → x 0=0) :
    (q:ℝ)*(∑ m, x m^2) ≤ energy q 0 b x := by
  haveI : NeZero q := ⟨by omega⟩
  rw [energy_split q _ b x a,bin_energy,←split_total b]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  let f := fun i : Signed t => (signed i : ZMod q)
  let z := fun r : ZMod q => ‖binValue (univ.filter (fun i => f i=r)) signed q 0 (splitAmp b x)‖^2
  have h (i : Signed t) : ((t+1:ℕ):ℤ)+|signed i| ≤ q := by have := bandwidth i;omega
  have p : Set.InjOn f (univ : Finset (Signed t)) :=
    fun i _ j _ e => signed_inj t (FiniteBand.isolated (bandwidth i) (h j) e)
  have o (i : Signed t) : z (f i) = ‖splitAmp b x i‖^2 := by
    unfold z binValue f
    rw [FiniteBand.residue_value signed (signed_inj t) bandwidth _ i (h i),norm_mul,unitZ,one_mul]
  simp_rw [←o]
  rw [←sum_image p]
  exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => sq_nonneg _)

end
end SphericalDesigns.Dense

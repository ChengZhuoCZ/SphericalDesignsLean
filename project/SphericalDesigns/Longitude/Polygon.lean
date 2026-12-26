import SphericalDesigns.Longitude.Bin
import SphericalDesigns.IsolatedRealEnergy

/-! From signed bins to the mean-subtracted real samples on a regular
polygon. The coefficient at positive frequency m is A(m) in Re Σ A(m)e^{imφ},
and hence A(m)/2 in the two-sided complex sum. -/
namespace SphericalDesigns.Construction.Staggered
open Finset Complex FiniteBand SphericalDesigns.Polar Latitude.PhysicalMass954.BoxCert
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1000000

variable {t q : ℕ}

def order (i : Fin t) := i.val + 1

def centeredEnergy (q : ℕ) (s : ℝ) (a : Fin t → ℂ) : ℝ :=
  ∑ n : Fin q, (ringEval order a s n - (∑ j : Fin q, ringEval order a s j) / q)^2

def rawEnergy (q : ℕ) (s : ℝ) (a : Fin t → ℂ) : ℝ :=
  ∑ n : Fin q, (ringEval order a s n)^2

lemma centered_le_raw (q : ℕ) (s : ℝ) (a : Fin t → ℂ) :
    centeredEnergy q s a ≤ rawEnergy q s a := by
  by_cases e : q = 0
  · simp [e, centeredEnergy, rawEnergy]
  haveI : NeZero q := ⟨e⟩
  rw [centeredEnergy, rawEnergy, polygon_centered, polygon_energy]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  apply sum_le_sum
  intro r _
  by_cases h : r = 0 <;> simp [nonconstant, h]

lemma rotated_amplitude (A : Fin t → ℂ) (s : ℝ) (i : Fin t ⊕ Fin t) :
    signedAmp (fun k => A k * phase (order k) s) i = phaseZ (positions i) s * signedAmp A i := by
  have pos (m : ℕ) : phaseZ m s = phase m s := by unfold phaseZ phase; push_cast; rfl
  have neg (m : ℤ) : phaseZ (-m) s = conj (phaseZ m s) := by
    unfold phaseZ
    rw [← Complex.exp_conj]
    push_cast
    congr 1
    simp
  cases i with
  | inl k =>
    change A k * phase (k.val+1) s/2 = phaseZ ((k.val:ℤ)+1) s * (A k/2)
    rw [← pos]
    push_cast
    ring
  | inr k =>
    change conj (A k * phase (k.val+1) s)/2 =
      phaseZ (-((k.val:ℤ)+1)) s * (conj (A k)/2)
    rw [neg, ← pos, map_mul]
    push_cast
    ring

def ordersIn (t : ℕ) (r : ZMod q) : Finset (Fin t ⊕ Fin t) :=
  univ.filter (fun i => (positions i : ZMod q) = r)

lemma folded_orders [NeZero q] (A : Fin t → ℂ) (s : ℝ) (r : ZMod q) :
    foldedAmplitudes order A s r =
      binValue (ordersIn t r) positions q s (signedAmp A) := by
  let B := fun k => A k * phase (order k) (anchorAngle q s)
  have eq : foldedAmplitudes order A s r = residues B r := by
    rw [residues_real]
    simp only [foldedAmplitudes, order, Nat.cast_add, Nat.cast_one, B]
  rw [eq, residues, binValue, ordersIn]
  apply sum_congr rfl
  exact fun i _ => rotated_amplitude A _ i

lemma sum_orders (q : ℕ) [NeZero q] (v : Fin t ⊕ Fin t → ℝ) :
    (∑ r : ZMod q, ∑ i ∈ ordersIn t r, v i) = ∑ i, v i :=
  sum_fiberwise univ (fun i => (positions i : ZMod q)) v

lemma single_normalization (q d : ℕ) (A : Fin t → ℂ) :
    (∑ i : Fin t ⊕ Fin t, singleWeight d q (positions i).natAbs * ‖signedAmp A i‖^2) =
    (∑ i, singleWeight d q (order i) * ‖A i‖^2) / 2 := by
  rw [Fintype.sum_sum_type, ← sum_add_distrib, sum_div]
  apply sum_congr rfl
  intro i _
  have e : ((i.val:ℤ)+1).natAbs = order i := by unfold order; omega
  simp only [positions, signedAmp, Sum.elim_inl, Sum.elim_inr, Int.natAbs_neg, e,
    norm_div, Complex.norm_ofNat, Complex.norm_conj]
  ring

lemma paired_normalization (q d : ℕ) (north : Bool) (A B : Fin t → ℂ) :
    2 * (∑ i : Fin t ⊕ Fin t, pairScore d q (positions i).natAbs north
      (signedAmp A i) (signedAmp B i)) =
    ∑ i, pairScore d q (order i) north (A i) (B i) := by
  rw [Fintype.sum_sum_type, ← sum_add_distrib, mul_sum]
  apply sum_congr rfl
  intro i _
  have e : ((i.val:ℤ)+1).natAbs = order i := by unfold order; omega
  simp only [positions, signedAmp, Sum.elim_inl, Sum.elim_inr, Int.natAbs_neg, e, pairScore,
    ← add_div, ← sub_div, ← map_add, ← map_sub, norm_div, Complex.norm_ofNat, Complex.norm_conj]
  ring

/-- Valid even if all frequencies in a residue class cancel. -/
theorem single_polygon {d : ℕ} (odd : d = 0 → Odd q) (s : ℝ) (A : Fin t → ℂ) :
    (q:ℝ)/2 * (∑ i, singleWeight d q (order i) * ‖A i‖^2) ≤ centeredEnergy q s A := by
  by_cases z : q = 0
  · subst q; simp [centeredEnergy]
  haveI : NeZero q := ⟨z⟩
  have h (r : ZMod q) :
      (∑ i ∈ ordersIn t r, singleWeight d q (positions i).natAbs * ‖signedAmp A i‖^2)
      ≤ ‖nonconstant (foldedAmplitudes order A s) r‖^2 := by
    have u := single_bin odd (ordersIn t r) positions pos_inj r
      (fun _ hi => (mem_filter.mp hi).2) s (signedAmp A)
    by_cases p : r = 0 <;> simpa only [nonconstant, p, if_true, if_false, norm_zero,
      zero_pow (by decide : 2 ≠ 0), folded_orders] using u
  have u := sum_le_sum (s := univ) (fun r _ => h r)
  rw [sum_orders, single_normalization] at u
  rw [centeredEnergy, polygon_centered, div_mul_eq_mul_div, mul_div_assoc]
  exact mul_le_mul_of_nonneg_left u (Nat.cast_nonneg _)

/-- The two staggered polygons may have arbitrary, different complex
amplitudes in every order. The shared origin s can be arbitrary. -/
theorem paired_polygon {d : ℕ} (odd : d = 0 → Odd q) (north : Bool)
    (s : ℝ) (A B : Fin t → ℂ) :
    (q:ℝ) * (∑ i, pairScore d q (order i) north (A i) (B i)) ≤
      centeredEnergy q s A + centeredEnergy q (s+1/2) B := by
  by_cases z : q = 0
  · subst q; simp [centeredEnergy]
  haveI : NeZero q := ⟨z⟩
  have h (r : ZMod q) :
      2 * (∑ i ∈ ordersIn t r, pairScore d q (positions i).natAbs north
        (signedAmp A i) (signedAmp B i)) ≤
      ‖nonconstant (foldedAmplitudes order A s) r‖^2 +
      ‖nonconstant (foldedAmplitudes order B (s+1/2)) r‖^2 := by
    have u := paired_bin odd north (ordersIn t r) positions pos_inj r
      (fun _ hi => (mem_filter.mp hi).2) s (signedAmp A) (signedAmp B)
    by_cases p : r = 0 <;> simpa only [nonconstant, p, if_true, if_false, norm_zero,
      zero_pow (by decide : 2 ≠ 0), add_zero, folded_orders] using u
  have u := sum_le_sum (s := univ) (fun r _ => h r)
  rw [← mul_sum, sum_orders, paired_normalization, sum_add_distrib] at u
  rw [centeredEnergy, centeredEnergy, polygon_centered, polygon_centered, ← mul_add]
  exact mul_le_mul_of_nonneg_left u (Nat.cast_nonneg _)

end
end SphericalDesigns.Construction.Staggered

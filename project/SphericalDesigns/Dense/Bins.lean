import SphericalDesigns.Dense.Classes

/-! Staggering with no restriction on the meridian mean. -/
namespace SphericalDesigns.Dense
open Finset Construction Construction.Staggered Construction.Latitude.PhysicalMass954.BoxCert
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

variable {I : Type*} {q : ℕ} [NeZero q]

lemma orient (U : Finset I) (m : I → ℤ) (inj : Function.Injective m)
    (b : ZMod q) (hb : ∀ i ∈ U, (m i : ZMod q) = b) :
    ∃ (r : ℕ) (c : ℤ) (j k : I → ℤ), 2*r ≤ q ∧ Set.InjOn k U ∧
      (∀ i ∈ U, m i = c+j i*q) ∧
      (∀ i ∈ U, (m i).natAbs = ((r:ℤ)+k i*q).natAbs) ∧
      ∀ i, (-1:ℂ)^(k i) = (-1:ℂ)^(j i) := by
  by_cases z : b=0
  · let k := fun i => m i / q
    have e (i) (hi : i ∈ U) : m i = 0 + k i*q := by
      have h : ((0:ℤ) : ZMod q) = (m i : ZMod q) := by rw [hb i hi,z,Int.cast_zero]
      have w := Int.ediv_mul_cancel ((ZMod.intCast_eq_intCast_iff_dvd_sub 0 (m i) q).mp h)
      simpa [k] using w.symm
    refine ⟨0,0,k,k,by omega,?_,e,fun i hi => by rw [e i hi,Nat.cast_zero],fun _ => rfl⟩
    intro i h j g a
    exact inj (by rw [e i h,e j g,a])
  obtain ⟨r,c,j,k,_,a,o,e,t,_,w⟩ := orient_bin U m inj b z hb
  exact ⟨r,c,j,k,a,o,e,t,w⟩

lemma bin_bound [DecidableEq I] (a : 13 ≤ q) (n : Bool)
    (U : Finset I) (m : I → ℤ) (inj : Function.Injective m) (b : ZMod q)
    (hb : ∀ i ∈ U, (m i : ZMod q) = b) (s : ℝ) (A B : I → ℂ) :
    2 * (∑ i ∈ U, score q (m i).natAbs n (A i) (B i)) ≤
      ‖binValue U m q s A‖^2+‖binValue U m q (s+1/2) B‖^2 := by
  obtain ⟨r,c,j,k,half,hk,eq,hm,parity⟩ := orient U m inj b hb
  have e (v : ℝ) (x : I → ℂ) : binValue U m q v x =
      ∑ i ∈ U, phaseZ (c+j i*q) (anchorAngle q v)*x i :=
    sum_congr rfl (fun i hi => by rw [eq i hi])
  rw [e,e,paired_exact (show 0 < q by omega)]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  let φ := fun i => phaseZ (c+j i*q) (anchorAngle q s)
  have h (d : Bool) (v : I → ℂ) := reindex_price U k hk (keys q r n d)
    (fun K => keys_fit q r K n d) v φ (fun _ => unitZ ..)
  apply le_trans _ (add_le_add (h false (fun i => (A i+(-1:ℂ)^(j i)*B i)/2))
    (h true (fun i => (A i-(-1:ℂ)^(j i)*B i)/2)))
  rw [←sum_add_distrib]
  exact sum_le_sum fun i hi => by
    simpa only [parity i] using score_le a half (hm i hi) n (A i) (B i)

lemma char_signed (a : ℤ) (s : ℝ) (i : Fin q) :
    phaseZ a (polygonAngle q s i) =
      ZMod.stdAddChar ((a:ZMod q)*(i.val:ZMod q))*phaseZ a (anchorAngle q s) := by
  have h (k : ℕ) : phaseZ k (polygonAngle q s i) =
      ZMod.stdAddChar (((k:ℤ):ZMod q)*(i.val:ZMod q))*phaseZ k (anchorAngle q s) := by
    simpa only [Polar.phase,phaseZ,Int.cast_natCast,Complex.ofReal_mul,Complex.ofReal_natCast] using char_phase k s i
  rcases a.natAbs_eq with u|u
  · conv_lhs => rw [u]
    conv_rhs => rw [u]
    exact h _
  · have e (k : ℤ) (x : ℝ) : phaseZ (-k) x = starRingEnd ℂ (phaseZ k x) := by
      unfold phaseZ;rw [←Complex.exp_conj];push_cast;congr 1;simp
    conv_lhs => rw [u]
    conv_rhs => rw [u]
    rw [e,e,h,map_mul,Int.cast_neg,neg_mul,AddChar.map_neg_eq_conj]

variable [Fintype I]

def output (m : I → ℤ) (A : I → ℂ) (φ : ℝ) := ∑ i, phaseZ (m i) φ*A i

lemma bin_energy (m : I → ℤ) (s : ℝ) (A : I → ℂ) :
    (∑ j : Fin q, ‖output m A (polygonAngle q s j)‖^2) =
      (q:ℝ) * ∑ r : ZMod q, ‖binValue (univ.filter (fun i => (m i:ZMod q)=r)) m q s A‖^2 := by
  let f := fun i => phaseZ (m i) (anchorAngle q s)*A i
  refine Eq.trans ?_ (sampled_ring_energy m f (D:=q))
  rw [←zfin_sum];apply sum_congr rfl;intro j _
  congr 2
  apply sum_congr rfl;intro i _
  dsimp only [f];rw [char_signed];ring

theorem pair_energy (a : 13 ≤ q) (n : Bool) (m : I → ℤ) (inj : Function.Injective m)
    (s : ℝ) (A B : I → ℂ) :
    2*q * (∑ i, score q (m i).natAbs n (A i) (B i)) ≤
      (∑ j : Fin q, ‖output m A (polygonAngle q s j)‖^2) +
      (∑ j : Fin q, ‖output m B (polygonAngle q (s+1/2) j)‖^2) := by
  classical
  rw [bin_energy,bin_energy,←mul_add,←sum_add_distrib,mul_comm (2:ℝ),mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  rw [←sum_fiberwise univ (fun i => (m i:ZMod q)),mul_sum]
  exact sum_le_sum fun r _ => bin_bound a n _ m inj r (fun _ hi => (mem_filter.mp hi).2) s A B

end
end SphericalDesigns.Dense

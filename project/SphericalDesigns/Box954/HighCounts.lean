import SphericalDesigns.Box954.CanonicalVertices
import SphericalDesigns.Counts.HighFrame

/-! Instantiate the uniform signed estimate on the original 954 grid.
Use the actual 504 prefix differences, including both central groups. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
open Real Finset SphericalDesigns.Polar SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Staggered Orders
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

def lift {α : Type} (f : Fin 504 → α) (j : ℕ) := f (Fin.ofNat 504 j)

@[simp] lemma lift_at {α : Type} (f : Fin 504 → α) (j : Fin 504) :
    lift f j.val = f j := by
  simp [lift,Fin.ofNat,Nat.mod_eq_of_lt j.isLt]

lemma dist_val (j : Fin 504) : (distIx j).val = min 125 (levelN 504 j.val) := rfl

lemma split (j : Fin 504) :
    (levelN 504 j.val = 0 → firstSize j = 13 ∧ secondSize j = 0) ∧
    (levelN 504 j.val ≠ 0 → secondSize j = firstSize j) := by
  have h := (actual_split j).2
  rw [dist_val] at h
  split at h <;> omega

theorem sizes : ∀ j : Fin 504, 13 ≤ firstSize j ∧ (secondSize j = 0 ∨ 13 ≤ secondSize j) := by
  have low : ∀ d : Fin 126, 0 < d.val → 26 ≤ Fast.low[d.val]! := by decide +kernel
  intro j
  have e := (actual_split j).2
  split at e
  · omega
  · next nz =>
    have m : 26 ≤ mass j.val :=
      (low _ (Nat.pos_of_ne_zero nz)).trans (Fast.okPopAll j).2.2.2
    have t := (actual_split j).1
    omega

lemma center (j : ℕ) : ideal j = nominalMass 954 504 j := by
  unfold nominalMass centerWeight ideal α mesh Tperiod centerAt SphericalDesigns.Mask.Coefficients.wScale mesh Tperiod
  norm_num
  ring_nf

lemma inner (j : Fin 504) (d : 21 < levelN 504 j.val) :
    |(mass j.val:ℝ) - nominalMass 954 504 j.val| ≤ 2 := by
  unfold levelN at d
  have u := actual_rounding j.val (by omega) (by omega)
  have v := actual_rounding (j.val+1) (by omega) (by omega)
  change |discrepancy j.val| ≤ 1 at u
  change |discrepancy (j.val+1)| ≤ 1 at v
  rw [← center,actual_increment j]
  exact (abs_sub ..).trans (by linarith only [u,v])

theorem counts : RingCounts 954 504 (lift firstSize) (lift secondSize) := by
  constructor
  · intro i hi
    let j : Fin 504 := ⟨i,hi⟩
    change 13 ≤ lift firstSize j
    rw [lift_at]
    exact (sizes j).1
  · intro i hi
    let j : Fin 504 := ⟨i,hi⟩
    change lift secondSize j = 0 ∨ 13 ≤ lift secondSize j
    simp only [lift_at]
    exact (sizes j).2
  · intro i hi a _
    let j : Fin 504 := ⟨i,hi⟩
    change lift secondSize j = lift firstSize j
    simp only [lift_at]
    exact (split j).2 a
  · intro i hi
    let j : Fin 504 := ⟨i,hi⟩
    have e : lift firstSize i + lift secondSize i = mass i := by
      change lift firstSize j + lift secondSize j = mass j.val
      rw [lift_at,lift_at,(actual_split j).1]
    rw [e]
    simpa only [nominalMass,centerWeight,Nat.cast_ofNat] using original954_upper i hi
  · intro i hi d
    let j : Fin 504 := ⟨i,hi⟩
    change |((lift firstSize j + lift secondSize j : ℕ):ℝ) - _| ≤ _
    rw [lift_at,lift_at,(actual_split j).1]
    exact inner j d

lemma phases : ∀ j < 504, admissible (levelN 504 j) (lift firstSize j) (lift secondSize j)
    (lift phaseA j) (lift phaseB j) := by
  intro i hi
  let j : Fin 504 := ⟨i,hi⟩
  change admissible (levelN 504 j) (lift firstSize j) (lift secondSize j) (lift phaseA j) (lift phaseB j)
  simp only [lift_at]
  refine ⟨fun e => ⟨?_,((split j).1 e).2⟩,fun a _ => ⟨(split j).2 a,rfl⟩⟩
  rw [((split j).1 e).1]
  exact ⟨6,rfl⟩

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High

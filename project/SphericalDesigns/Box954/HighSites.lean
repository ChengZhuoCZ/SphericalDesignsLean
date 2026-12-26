import SphericalDesigns.Box954.HighCounts
import SphericalDesigns.Box954.SourceFourier
import SphericalDesigns.Box954.ActualAngles954

/-! The original box uses a pole-facing coordinate on both hemispheres.
For far southern pairs interchange the two ordinates, so that the first
one always has the larger global colatitude. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High
open Real Finset SphericalDesigns.Polar SphericalDesigns.Mask.Tail SphericalDesigns.Wind
open Staggered Orders
noncomputable section
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536

def scaled (q : chartCell) (b : Bool) (j : Fin 504) : ℝ :=
  centerAt 954 1009 j + chartSign j
    (siteZ j (q.val true j) + (if b then physicalSpread j (q.val true j) (q.val false j)
      else -physicalSpread j (q.val true j) (q.val false j)))

lemma angle (q : chartCell) (b : Bool) (j : Fin 504) : siteAngle q j b = scaled q b j / 954 := by
  have e : centerAt 954 1009 j = ((j.val:ℝ)+3/4)*(2*π*954/1009) := by
    unfold centerAt mesh Tperiod
    push_cast
    ring
  unfold scaled
  rw [e]
  rfl

def reverse (j : Fin 504) := 252 ≤ j.val ∧ 45 ≤ levelN 504 j.val
instance (j : Fin 504) : Decidable (reverse j) := by unfold reverse; infer_instance

def oriented (q : chartCell) (b : Bool) (j : Fin 504) :=
  scaled q (if reverse j then !b else b) j

lemma gaps (q : chartCell) (b : Bool) (j : Fin 504) :
    |oriented q b j - centerAt 954 1009 j| ≤ 9/10 := by
  have hin := in_physical q.property j
  have n := offsets_in_band j hin (spread_shape j hin)
  have w := n.le.trans (Counts.threshold_le _)
  change |siteZ j (q.val true j)| + |physicalSpread j (q.val true j) (q.val false j)| ≤ _ at w
  unfold oriented scaled
  rw [add_sub_cancel_left,chartSign_abs]
  apply (abs_add_le ..).trans
  split_ifs <;> first | exact w | rwa [abs_neg]

lemma window (q : chartCell) (j : Fin 504) (far : 45 ≤ levelN 504 j.val) :
    |siteZ j (q.val true j)| ≤ Z ∧
    |physicalSpread j (q.val true j) (q.val false j)-1/2| ≤ S := by
  have lev : 45 ≤ (distIx j).val := by rw [dist_val]; omega
  unfold physicalSpread siteV
  rw [if_neg (show (distIx j).val ≠ 0 by omega)]
  exact Counts.far_window lev (in_physical q.property j) (original_lower j)

lemma halves (q : chartCell) (j : Fin 504) (far : 45 ≤ levelN 504 j.val) :
    (oriented q true j + oriented q false j)/2 - centerAt 954 1009 j =
      chartSign j (siteZ j (q.val true j)) ∧
    (oriented q true j - oriented q false j)/2 =
      physicalSpread j (q.val true j) (q.val false j) := by
  by_cases s : 252 ≤ j.val <;>
    simp [oriented,reverse,far,s,scaled,chartSign] <;> ring

theorem sites (q : chartCell) :
    SiteBounds 954 504 (lift (oriented q true)) (lift (oriented q false)) := by
  constructor
  · intro i hi
    let j : Fin 504 := ⟨i,hi⟩
    change |lift (oriented q true) j - centerAt 954 1009 j| ≤ 9/10 ∧
      |lift (oriented q false) j - centerAt 954 1009 j| ≤ 9/10
    rw [lift_at,lift_at]
    exact ⟨gaps ..,gaps ..⟩
  · intro i hi far
    let j : Fin 504 := ⟨i,hi⟩
    change |(lift (oriented q true) j + lift (oriented q false) j)/2-centerAt 954 1009 j| ≤ Z
    rw [lift_at,lift_at,(halves q j far).1,chartSign_abs]
    exact (window q j far).1
  · intro i hi far
    let j : Fin 504 := ⟨i,hi⟩
    change |(lift (oriented q true) j - lift (oriented q false) j)/2-1/2| ≤ S
    rw [lift_at,lift_at,(halves q j far).2]
    exact (window q j far).2

theorem grid (q : chartCell) :
    FrameGrid 954 504 (lift firstSize) (lift secondSize)
      (lift (oriented q true)) (lift (oriented q false)) := by
  refine ⟨by decide,by decide,by norm_num,by norm_num,?_,counts,sites q⟩
  norm_num [mesh,Tperiod]
  linarith only [pi_gt_d6]

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.High

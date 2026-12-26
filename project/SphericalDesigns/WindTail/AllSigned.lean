import SphericalDesigns.WindTail.KeptPrices
import SphericalDesigns.WindTail.MeridianFrame

/-! Signed radial estimate, main proof pp. 31–37. The two sites below are
the physical scaled colatitudes. No equality between the two polar caps,
or nonnegative sign for the discarded terms, is required. -/
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Wind SphericalDesigns.Polar
open SphericalDesigns.Construction.Staggered
noncomputable section
set_option maxHeartbeats 1200000

variable {r k L n j : ℕ} {q p : ℕ → ℕ} {a b : ℕ → ℝ}

structure SiteBounds (L n : ℕ) (a b : ℕ → ℝ) : Prop where
  gaps : ∀ j < n, |a j-centerAt L (2*n+1) j| ≤ 9/10 ∧ |b j-centerAt L (2*n+1) j| ≤ 9/10
  mid : ∀ j < n, 45 ≤ levelN n j → |(a j+b j)/2-centerAt L (2*n+1) j| ≤ Z
  spread : ∀ j < n, 45 ≤ levelN n j → |(a j-b j)/2-1/2| ≤ S

lemma SiteBounds.realize (D : SiteBounds L n a b) :
    ∃ z s : Shift (2*n+1), (∀ j, |z j| ≤ Z) ∧ (∀ j, |s j| ≤ S) ∧
      ∀ j < n, 45 ≤ levelN n j →
      actualSite L z s false j = a j ∧ actualSite L z s true j = b j := by
  let z : Shift (2*n+1) := fun j => if j.val < n ∧ 45 ≤ levelN n j.val then
    (a j.val+b j.val)/2 - centerAt L (2*n+1) j.val else 0
  let s : Shift (2*n+1) := fun j => if j.val < n ∧ 45 ≤ levelN n j.val then
    (a j.val-b j.val)/2 - 1/2 else 0
  refine ⟨z,s,?_,?_,?_⟩
  · intro i
    dsimp only [z]
    split
    · next h => exact D.mid _ h.1 h.2
    · norm_num [Z]
  · intro i
    dsimp only [s]
    split
    · next h => exact D.spread _ h.1 h.2
    · norm_num [S]
  intro j jn lev
  have val : (j : ZMod (2*n+1)).val = j := by rw [ZMod.val_natCast, Nat.mod_eq_of_lt (by omega)]
  simp only [actualSite,site,displ,z,s,val,if_pos (And.intro jn lev),centerAt,
    Bool.false_eq_true,if_true,if_false]
  constructor <;> ring

def nativeRow (r L n : ℕ) (q p : ℕ → ℕ) (a b : ℕ → ℝ) (w : Fin (k+1) → ℂ) (j : ℕ) : ℝ :=
  signedRow (levelN n j) (q j) (p j) (r+2)
    (nativeV (m:=r+1) L (a j/L) w) (nativeH (m:=r+1) L (a j/L) w)
    (nativeV (m:=r+1) L (b j/L) w) (nativeH (m:=r+1) L (b j/L) w)

lemma kept_lower (C : RingCounts L n q p) (l : 950 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 6)
    (high : 310 ≤ r+2) (w : Fin (k+1) → ℂ) (hj : j ∈ kept r L (2*n+1)) (a b : ℕ → ℝ) :
    mesh L (2*n+1)*sourceFour r k L w (centerAt L (2*n+1) j) (a j) (b j)
      ≤ nativeRow r L n q p a b w j := by
  have lp : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  obtain ⟨jn,lev⟩ := retained_level lp high hu hj
  have keep : (↑(r+2:ℕ):ℝ)/(144/125) ≤ centerWeight L n j := by
    push_cast
    exact (mem_filter.mp hj).2
  have mh : (310:ℝ) ≤ ↑(r+2:ℕ) := by exact_mod_cast high
  obtain ⟨_,eq,lo,bot,top⟩ := C.large_center l hl hu jn (by linarith only [keep,mh])
  unfold nativeRow
  rw [eq]
  have e := kept_score lev high lo keep bot top
    (nativeV (m:=r+1) L (a j/L) w) (nativeH (m:=r+1) L (a j/L) w)
    (nativeV (m:=r+1) L (b j/L) w) (nativeH (m:=r+1) L (b j/L) w)
  rw [Nat.cast_add,Nat.cast_ofNat] at e
  exact e

lemma omitted_lower (C : RingCounts L n q p) (D : SiteBounds L n a b) (l : 950 ≤ L)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (hu : mesh L (2*n+1) ≤ 6)
    (top : r+2+k < L) (high : 310 ≤ r+2) (w : Fin (k+1) → ℂ) :
    -(648/10^8)*nativeEnergy (r+1) k w ≤
      ∑ j ∈ range n \ kept r L (2*n+1), nativeRow r L n q p a b w j := by
  let U := range n \ kept r L (2*n+1)
  let m : ℝ := (r:ℝ)+2
  let f := fun y : ℝ => modePoint (m:=r+1) L (y/L) w
  have lp : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  have phys (j : ℕ) (hj : j ∈ U) : j < n := mem_range.mp (mem_sdiff.mp hj).1
  have cap (j : ℕ) (hj : j ∈ U) : |centerWeight L n j| ≤ m/(144/125) := by
    have jn := phys j hj
    have jm : j < 2*n+1 := by omega
    have pos : 0 < centerWeight L n j := (physical_centers lp j jm).2.1.mpr jn
    rw [abs_of_pos pos]
    apply le_of_not_ge
    exact fun h => (mem_sdiff.mp hj).2 (mem_filter.mpr ⟨mem_range.mpr jm,h⟩)
  have budget := signed_cap_sum top high w U (fun j => q j+p j) a b
    (le_trans (by norm_num) hl) hu phys cap (fun j hj => D.gaps j (phys j hj))
    (fun j hj => C.outer j (phys j hj))
  rw [neg_mul]
  refine (neg_le_neg budget).trans ?_
  rw [← sum_neg_distrib]
  apply sum_le_sum
  intro j hj
  have jn := phys j hj
  have loss := group_loss high (C.first j jn) (C.second j jn) (C.paired j jn)
    (|centerWeight L n j| ≤ (↑(r+2:ℕ):ℝ)/(6/5)) (C.narrow_cap l hl hu jn high)
    (nativeV (m:=r+1) L (a j/L) w) (nativeH (m:=r+1) L (a j/L) w)
    (nativeV (m:=r+1) L (b j/L) w) (nativeH (m:=r+1) L (b j/L) w)
  simp only [Nat.cast_add,Nat.cast_ofNat,siteNorm,norm_mode,neg_mul] at loss ⊢
  exact loss

/-- The original signed form includes *all* physical groups. This proves
the first inequality of (5) for each high order, before summation in m. -/
theorem all_signed_lower (C : RingCounts L n q p) (D : SiteBounds L n a b)
    (large : 950 ≤ L) (top : r+2+k < L) (high : 310 ≤ r+2) (lm : L < 2*n+1)
    (al : 661/1250 ≤ ((2*n+1:ℕ):ℝ)/L/2) (ah : ((2*n+1:ℕ):ℝ)/L ≤ 1060/1000)
    (hl : 5929/1000 ≤ mesh L (2*n+1)) (w : Fin (k+1) → ℂ) :
    191/10^5*nativeEnergy (r+1) k w ≤ ∑ j ∈ range n, nativeRow r L n q p a b w j := by
  have lp : 0 < (L:ℝ) := by exact_mod_cast (show 0 < L by omega)
  have hu := (real_mesh (by omega) lm (by linarith only [al]) ah).2
  obtain ⟨z,s,hz,hs,eq⟩ := D.realize
  let M := 2*n+1
  let J := kept r L M
  have sub : J ⊆ range n := fun _ hj => mem_range.mpr (retained_level lp high hu hj).1
  have retain := retained_true_coercivity large top high lm al ah w z s hz hs
  have row : 1919/10^6*nativeEnergy (r+1) k w ≤ ∑ j ∈ J, nativeRow r L n q p a b w j := by
    refine retain.trans ?_
    rw [mul_sum]
    apply sum_le_sum
    intro j hj
    obtain ⟨jn,lev⟩ := retained_level lp high hu hj
    obtain ⟨ea,eb⟩ := eq j jn lev
    rw [ea,eb]
    exact kept_lower C large hl hu high w hj a b
  rw [← sum_sdiff sub]
  have omitted := omitted_lower C D large hl hu top high w
  have pos : 0 ≤ nativeEnergy (r+1) k w := enPos ..
  change _ ≤ (∑ j ∈ range n \ J, nativeRow r L n q p a b w j) + _
  change _ ≤ (∑ j ∈ range n \ J, nativeRow r L n q p a b w j) at omitted
  linarith only [row,omitted,pos]

end
end SphericalDesigns.Mask.Tail

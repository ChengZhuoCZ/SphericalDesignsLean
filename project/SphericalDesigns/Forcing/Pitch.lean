import SphericalDesigns.Forcing.Prefix
import SphericalDesigns.Projector.Envelope

namespace SphericalDesigns.Construction.Forcing
open Real Finset Counts Projector Transition.Geom SphericalDesigns.Mask.Tail
open SphericalDesigns.Wind SphericalDesigns.Mask.Coefficients
noncomputable section
set_option maxHeartbeats 1600000
set_option maxRecDepth 65536

def center (p : ℕ) : ℚ := p / 10^8
def low (p : ℕ) := center p - 23/10^5
def high (p : ℕ) := center p + 23/10^5

def Pitch (i : Fin 26) (p : ℕ) : Prop :=
  5 ≤ low p ∧ high p ≤ 6 ∧ low p * upper i ≤ 62831840 ∧ 62831860 ≤ high p * lower i
instance (i : Fin 26) (p : ℕ) : Decidable (Pitch i p) := by unfold Pitch;infer_instance

def firstParam (L n p : ℕ) := (mesh L (2*n+1)^2 - (center p:ℝ)^2)/(275/10^5)
def nextParam (L n : ℕ) := (mesh L (2*n+1)^4 / (6*L^2) - 104/10^6) / (104/10^6)

variable {L n p d : ℕ} {i : Fin 26} {W : Limits}

lemma Pitch.band (a : Pitch i p) (g : Grid L n i) :
    5 ≤ (low p:ℝ) ∧ (low p:ℝ) ≤ mesh L (2*n+1) ∧
      mesh L (2*n+1) ≤ (high p:ℝ) ∧ (high p:ℝ) ≤ 6 := by
  obtain ⟨_,_,_,_,o,u,_⟩ := rows_checked i
  have hl : 0 < (lower i:ℝ) := by exact_mod_cast (show 0 < lower i by omega)
  have hu : 0 < (upper i:ℝ) := by exact_mod_cast (show 0 < upper i by omega)
  refine ⟨by exact_mod_cast a.1,?_,?_,by exact_mod_cast a.2.1⟩
  · exact le_of_mul_le_mul_right (le_trans (by exact_mod_cast a.2.2.1) g.mesh_product.2.1) hu
  · exact le_of_mul_le_mul_right (le_trans g.mesh_product.2.2 (by exact_mod_cast a.2.2.2)) hl

lemma Pitch.square (a : Pitch i p) (g : Grid L n i) :
    |firstParam L n p| ≤ 1 := by
  have b := a.band g
  have h₀ := g.mesh_product.1
  have h₁ := g.spacing.2
  rw [firstParam,abs_div,abs_of_pos (by norm_num : 0 < (275:ℝ)/10^5),div_le_iff₀ (by norm_num),
    sq_sub_sq,abs_mul]
  unfold low high at b
  push_cast at b
  have h₂ : |mesh L (2*n+1) - (center p:ℝ)| ≤ 23/10^5 :=
    abs_le.mpr ⟨by linarith only [b.2.1],by linarith only [b.2.2.1]⟩
  have h₃ : |mesh L (2*n+1) + (center p:ℝ)| ≤ 119/10 :=
    abs_le.mpr ⟨by linarith only [h₀,b.1],by linarith only [h₁,b.2.1]⟩
  rcases abs_le.mp h₂ with ⟨_,_⟩
  first | exact (mul_le_mul h₂ h₃ (abs_nonneg _) (by norm_num)).trans (by norm_num)
        | exact (mul_le_mul h₃ h₂ (abs_nonneg _) (by norm_num)).trans (by norm_num)

lemma nextParam_bound (g : Grid L n i) (big : 1000 ≤ L) : |nextParam L n| ≤ 1 := by
  have hp := g.mesh_product.1
  have lp := g.positive
  have l : 1000 ≤ (L:ℝ) := by exact_mod_cast big
  have t : mesh L (2*n+1)^4/(6*L^2) ≤ (5941/1000:ℝ)^4/(6*1000^2) := by
    have u := g.spacing.2
    gcongr
  rw [nextParam,abs_div,abs_of_pos (by norm_num : 0 < (104:ℝ)/10^6),div_le_iff₀ (by norm_num),abs_le]
  constructor
  · linarith only [show 0 ≤ mesh L (2*n+1)^4/(6*L^2) by positivity]
  · linarith only [t]

def cen (i : Fin 26) (p d : ℕ) : ℚ :=
  initialSum i (d+1) - cum v (d+1)*(center p)^2 + cum c (d+1)*(104/10^6)
def da (d : ℕ) : ℚ := -(cum v (d+1)) * (275/10^5)
def db (d : ℕ) : ℚ := cum c (d+1)*(104/10^6)

lemma affine (g : Grid L n i) (big : 1000 ≤ L) (hd : d < 21) (p : ℕ) :
    |discrepancy L n i (d+1) - ((cen i p d:ℝ)+firstParam L n p*da d+nextParam L n*db d)| ≤
    (cum e (d+1):ℝ) := by
  have z := prefix_error g big (d+1)
  dsimp only at z
  rw [←abs_neg]
  convert z using 2
  rw [discrepancy,count,if_pos (by omega),cen,firstParam,nextParam,da,db]
  push_cast
  ring

end
end SphericalDesigns.Construction.Forcing

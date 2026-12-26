import SphericalDesigns.Dense.Rings
import SphericalDesigns.ChartCorrection
import SphericalDesigns.Box954.DirectionalRead

/-! The invariant rows consist of real cosine harmonics, with even
radial offset and strictly positive total degree. -/
namespace SphericalDesigns.Dense
open Finset Real Polar
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 8192

abbrev Width {t : ℕ} (m : Fin (t+1)) := t-m.val
abbrev Offset {t : ℕ} (m : Fin (t+1)) := Fin (Width m+1)
def kept {t : ℕ} (m : Fin (t+1)) (k : Offset m) := 0 < m.val+k.val ∧ k.val%2=0
instance {t : ℕ} (m : Fin (t+1)) (k : Offset m) : Decidable (kept m k) :=
  by unfold kept;infer_instance
abbrev Modes (t : ℕ) := Σ m : Fin (t+1), {k : Offset m // kept m k}
abbrev Rows (t : ℕ) := EuclideanSpace ℝ (Modes t)

variable {t : ℕ}

lemma total_le (m : Fin (t+1)) (k : Offset m) : m.val+k.val ≤ t := by
  have := k.isLt;unfold Width at this;omega

def entryAt (i : Modes t) : FullIdx t :=
  let l := i.1.val + i.2.val.val
  let v : Fin t := ⟨l-1,by have := total_le i.1 i.2.val;have := i.2.property.1;omega⟩
  ⟨v,if i.1.val=0 then .inl () else .inr (⟨i.1.val-1,by dsimp [v,l];omega⟩,false)⟩

def fullOrder (i : FullIdx t) : ℕ := i.2.elim (fun _ => 0) (fun m => m.1.val+1)

lemma entry_degree (i : Modes t) :
    (entryAt i).1.val+1 = i.1.val+i.2.val.val :=
  Nat.sub_add_cancel i.2.property.1

lemma entry_order (i : Modes t) : fullOrder (entryAt i) = i.1.val := by
  simp only [entryAt,fullOrder]
  split <;> simp only [Sum.elim_inl,Sum.elim_inr] <;> omega

lemma entry_inj (t : ℕ) : Function.Injective (entryAt (t:=t)) := by
  rintro ⟨m,k⟩ ⟨n,l⟩ e
  have h : m.val=n.val := by
    rw [←show fullOrder (entryAt ⟨m,k⟩)=m.val from entry_order _,e,entry_order]
  obtain rfl := Fin.ext h
  have r := entry_degree (t:=t) ⟨m,k⟩
  rw [e,entry_degree] at r
  have rr : m.val+k.val.val=m.val+l.val.val := r.symm
  have : k=l := Subtype.ext (Fin.ext (Nat.add_left_cancel rr))
  rw [this]

def cutRows (t : ℕ) : FullRows t →L[ℝ] Rows t :=
  LinearMap.toContinuousLinearMap {
    toFun := fun z => WithLp.toLp 2 (fun i => z (entryAt i))
    map_add' := by intros;ext; rfl
    map_smul' := by intros;ext; rfl }

lemma cut_apply (z : FullRows t) (i : Modes t) : cutRows t z i = z (entryAt i) := rfl

lemma cut_le (z : FullRows t) : ‖cutRows t z‖ ≤ ‖z‖ := by
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  rw [EuclideanSpace.norm_sq_eq,EuclideanSpace.norm_sq_eq]
  simp only [cut_apply]
  rw [←sum_image (f:=fun i => ‖z i‖^2) (s:=univ) (entry_inj t).injOn]
  exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => sq_nonneg _)

def coefficients (y : Rows t) (m : Fin (t+1)) (k : Offset m) : ℝ :=
  if a : kept m k then y ⟨m,⟨k,a⟩⟩ else 0

lemma even_coeff (y : Rows t) (m : Fin (t+1)) : evenBand (Width m) (coefficients y m) := by
  intro i e;exact dif_neg fun a => e a.2

lemma zero_coeff (y : Rows t) (m : Fin (t+1)) (e : m.val=0) : coefficients y m 0 = 0 := by
  simp [coefficients,kept,e]

lemma coeff_sum (y : Rows t) (m : Fin (t+1)) (f : Offset m → ℝ → ℝ)
    (z : ∀ k, f k 0=0) :
    (∑ k, f k (coefficients y m k)) = ∑ k : {k // kept m k}, f k.val (y ⟨m,k⟩) := by
  rw [←Fintype.sum_subtype_add_sum_subtype (kept m) (fun k => f k (coefficients y m k))]
  have e : (∑ k : {k // ¬kept m k}, f k.val (coefficients y m k.val)) = 0 :=
    sum_eq_zero fun k _ => by rw [coefficients,dif_neg k.property,z]
  rw [e,add_zero]
  exact sum_congr rfl fun k _ => by rw [coefficients,dif_pos k.property]

theorem coefficients_norm (y : Rows t) :
    (∑ m : Fin (t+1), ∑ k, (coefficients y m k)^2) = ‖y‖^2 := by
  rw [EuclideanSpace.norm_sq_eq,Fintype.sum_sigma]
  simp only [Real.norm_eq_abs,sq_abs]
  exact sum_congr rfl fun m _ => coeff_sum y m (fun _ z => z^2) (by simp)

end
end SphericalDesigns.Dense

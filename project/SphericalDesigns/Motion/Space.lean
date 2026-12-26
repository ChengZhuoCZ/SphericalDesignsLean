import SphericalDesigns.Aliases.Initial
import SphericalDesigns.Box954.CenteredMotion

/-! The fixed motion space for one grid. Only the meridian
component has its mean removed, separately on every polygon. -/
namespace SphericalDesigns.Construction.Motion
open Real Finset Counts SphericalDesigns.Polar
open Latitude.PhysicalMass954.BoxCert (northAverage north_sum)
open scoped RealInnerProductSpace
noncomputable section
set_option maxHeartbeats 1500000

abbrev Raw (L n : ℕ) (i : Fin 26) := EuclideanSpace ℝ (Vertex L n i × Bool)
def space (L n : ℕ) (i : Fin 26) : Submodule ℝ (Raw L n i) where
  carrier := {w | ∀ j : Fin n,
    (∑ k : Fin (q L n i j), w (⟨j,.inl k⟩,true)) = 0 ∧
    (∑ k : Fin (p L n i j), w (⟨j,.inr k⟩,true)) = 0}
  zero_mem' := by intro j;simp
  add_mem' := by
    intro x y hx hy j
    obtain ⟨a,b⟩ := hx j
    obtain ⟨c,d⟩ := hy j
    constructor <;> simp only [PiLp.add_apply,sum_add_distrib,a,b,c,d,zero_add]
  smul_mem' := by
    intro c x h j
    obtain ⟨a,b⟩ := h j
    constructor <;> simp only [PiLp.smul_apply,smul_eq_mul,←mul_sum,a,b,mul_zero]

variable {L n : ℕ} {i : Fin 26}

def power (w : space L n i) (a : Vertex L n i) :=
  w.val (a,true)^2 + w.val (a,false)^2

lemma energy (w : space L n i) : ∑ a, power w a = ‖w‖^2 := by
  change _ = ‖w.val‖^2
  rw [EuclideanSpace.norm_sq_eq,Fintype.sum_prod_type]
  simp only [power,Fintype.sum_bool,Real.norm_eq_abs,sq_abs]

lemma one_le (w : space L n i) (a : Vertex L n i) : power w a ≤ ‖w‖^2 := by
  rw [←energy]
  exact single_le_sum (f:=power w) (fun _ _ => add_nonneg (sq_nonneg _) (sq_nonneg _)) (mem_univ a)

lemma coord_cont (a : Vertex L n i) (e : Bool) :
    Continuous (fun w : space L n i => w.val (a,e)) :=
  (EuclideanSpace.proj (𝕜:=ℝ) (ι:=Vertex L n i × Bool) (a,e)).continuous.comp continuous_subtype_val

abbrev Field (L n : ℕ) (i : Fin 26) := Vertex L n i × Bool → ℝ
def mean (b : Field L n i) (j : Fin n) : Group L n i j.val → ℝ
  | .inl _ => northAverage fun k : Fin (q L n i j) => b (⟨j,.inl k⟩,true)
  | .inr _ => northAverage fun k : Fin (p L n i j) => b (⟨j,.inr k⟩,true)

def center (b : Field L n i) : space L n i :=
  ⟨WithLp.toLp 2 (fun v => b v - if v.2 then mean b v.1.1 v.1.2 else 0),by
    intro j
    exact ⟨north_sum _,north_sum _⟩⟩

lemma center_sum {N : ℕ} (a v : Fin N → ℝ) (zero : ∑ k, v k = 0) :
    ∑ k, v k*(a k - northAverage a) = ∑ k, v k*a k := by
  simp only [mul_sub,sum_sub_distrib,←sum_mul,zero,zero_mul,sub_zero]

theorem center_pair (b : Field L n i) (w : space L n i) :
    ⟪center b,w⟫ = ∑ a : Vertex L n i,
      (w.val (a,true)*b (a,true) + w.val (a,false)*b (a,false)) := by
  change ⟪(center b).val,w.val⟫ = _
  rw [EuclideanSpace.inner_eq_star_dotProduct]
  simp only [dotProduct,Pi.star_apply,star_trivial,Fintype.sum_prod_type,Fintype.sum_bool]
  change (∑ a : Vertex L n i, (w.val (a,true)*(b (a,true)-mean b a.1 a.2) +
    w.val (a,false)*(b (a,false)-0))) = _
  simp only [sub_zero,sum_add_distrib]
  apply congrArg (· + _)
  rw [Fintype.sum_sigma,Fintype.sum_sigma]
  apply sum_congr rfl
  intro j _
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  exact congrArg₂ (·+·) (center_sum _ _ (w.property j).1) (center_sum _ _ (w.property j).2)

theorem center_norm (b : Field L n i) :
    ‖center b‖^2 = ∑ a : Vertex L n i,
      ((b (a,true)-mean b a.1 a.2)^2 + b (a,false)^2) := by
  rw [←energy]
  simp only [power,center,PiLp.toLp_apply,if_true,if_false,sub_zero,Bool.false_eq_true]

end
end SphericalDesigns.Construction.Motion


import SphericalDesigns.Bridge.Defect
import SphericalDesigns.Bridge.Null
import SphericalDesigns.Bridge.Box
import SphericalDesigns.Bridge.Continuity

/-! Solve the exterior and endpoint equations together. In this system
the two pulse amplitudes are independent, including when L is odd. -/
namespace SphericalDesigns.Construction.Bridge
open Real Counts SphericalDesigns.Mask.Tail
noncomputable section
set_option maxHeartbeats 1500000
variable {L n : ℕ} {i : Fin 26} {k : ℤ}

abbrev Aux (n : ℕ) := Field (n+1) × (Bool → ℝ)

def ends (n : ℕ) : Field n →ₗ[ℝ] (Bool → ℝ) where
  toFun v := fun s => Y v (if s then n-1 else 0)
  map_add' _ _ := by ext s;cases s <;> simp only [Y,if_true,Bool.false_eq_true,if_false,Pi.add_apply] <;> split <;> simp
  map_smul' _ _ := by ext s;cases s <;> simp only [Y,if_true,Bool.false_eq_true,if_false,Pi.smul_apply,RingHom.id_apply] <;> split <;> simp

lemma ends_eq (r : Field n) (s : Bool) (h : 0 < n) :
    ends n r s = r false ⟨if s then n-1 else 0,by split <;> omega⟩ := by
  simp only [ends,LinearMap.coe_mk,AddHom.coe_mk,Y,dif_pos (show (if s then n-1 else 0) < n by
    split <;> omega)]

lemma ends_pole {r t : Field n} (e : ends n r = ends n t)
    (j : Fin n) (hj : levelN n j = 0) : r false j = t false j := by
  let s : Bool := decide (j.val ≠ 0)
  have h : 0 < n := Fin.pos j
  have a : (⟨if s then n-1 else 0,by split <;> omega⟩ : Fin n) = j := by
    apply Fin.ext
    simp only [s,decide_eq_true_eq]
    unfold levelN at hj
    split <;> omega
  have b := congrFun e s
  rw [ends_eq _ _ h,ends_eq _ _ h,a] at b
  exact b

def supplement (L n : ℕ) : Aux n →ₗ[ℝ] Whole n where
  toFun z := nulls L n z.2 + transfer L n z.1
  map_add' _ _ := by simp only [Prod.fst_add,Prod.snd_add,map_add];abel
  map_smul' _ _ := by simp only [Prod.smul_fst,Prod.smul_snd,map_smul,RingHom.id_apply,smul_add]

def balance (L n : ℕ) : Aux n →ₗ[ℝ] Aux n where
  toFun z := (z.1 - outside n (supplement L n z), ends n (inside n (supplement L n z)))
  map_add' _ _ := by
    apply Prod.ext <;> simp only [Prod.fst_add,Prod.snd_add,map_add] <;> abel
  map_smul' _ _ := by
    apply Prod.ext <;> simp only [Prod.smul_fst,Prod.smul_snd,map_smul,RingHom.id_apply,smul_sub]

def Balanced (L n : ℕ) (b : Whole n) (t : Bool → ℝ) (z : Aux n) : Prop :=
  outside n (b + supplement L n z) = z.1 ∧ ends n (inside n (b + supplement L n z)) = t

lemma balance_iff (L : ℕ) (b : Whole n) (t : Bool → ℝ) (z : Aux n) :
    Balanced L n b t z ↔ balance L n z = (outside n b, t - ends n (inside n b)) := by
  simp only [Balanced,balance,LinearMap.coe_mk,AddHom.coe_mk,map_add,Prod.mk.injEq]
  rw [sub_eq_iff_eq_add,eq_sub_iff_add_eq,add_comm (ends n _)]
  exact and_congr Eq.comm Iff.rfl

def Regular (L n : ℕ) : Prop := ∀ z : Aux n, Balanced L n 0 0 z → z = 0

def basis (reg : Regular L n) : Aux n ≃ₗ[ℝ] Aux n :=
  let inj : Function.Injective (balance L n) := by
    intro x y eq
    apply sub_eq_zero.mp
    apply reg
    rw [balance_iff,map_sub,eq,sub_self,map_zero,map_zero,map_zero,sub_zero]
    rfl
  LinearEquiv.ofBijective (balance L n)
    ⟨inj,LinearMap.injective_iff_surjective.mp inj⟩

def solve (reg : Regular L n) : Aux n →ₗ[ℝ] Aux n := (basis reg).symm.toLinearMap

lemma balanced (reg : Regular L n) (b : Whole n) (t : Bool → ℝ) :
    Balanced L n b t (solve reg (outside n b,t - ends n (inside n b))) := by
  rw [balance_iff]
  exact (basis reg).apply_symm_apply _

theorem observe_balanced (g : Counts.Grid L n i) (hk : k.natAbs ≤ L-1)
    {b : Whole n} {t : Bool → ℝ} {z : Aux n} (h : Balanced L n b t z) :
    observe L n (k/L) (inside n (b + supplement L n z)) = full L n k b := by
  change observe L n _ (inside n (b + (nulls L n z.2 + transfer L n z.1))) = _
  have e : outside n (b + nulls L n z.2 + transfer L n z.1) = z.1 := by
    rw [add_assoc];exact h.1
  rw [←add_assoc,projected g hk _ _ e,map_add,full_nulls g hk,add_zero]

end
end SphericalDesigns.Construction.Bridge

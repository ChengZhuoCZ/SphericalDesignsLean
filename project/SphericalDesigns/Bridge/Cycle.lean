import SphericalDesigns.Bridge.Frequency

/-! Partition of the full lattice into the physical arc and the
exterior arc. Exterior label p denotes the residue -p-1. -/
namespace SphericalDesigns.Construction.Bridge
open Real Finset Counts Latitude
open Complex (I)
noncomputable section
set_option maxHeartbeats 1400000
variable {n L : ℕ}

def neg (p : Fin (n+1)) : Cycle n := ((2*n-p.val:ℕ) : Cycle n)
lemma neg_val (p : Fin (n+1)) : (neg p).val = 2*n-p.val :=
  ZMod.val_natCast_of_lt (by omega)
lemma neg_eq (p : Fin (n+1)) : neg p = ((-(p.val:ℤ)-1 : ℤ) : Cycle n) := by
  rw [neg,show 2*n-p.val = (2*n+1)-(p.val+1) by omega,
    Nat.cast_sub (by omega),ZMod.natCast_self]
  push_cast
  ring

def addr : Fin n ⊕ Fin (n+1) → Cycle n := Sum.elim (fun j : Fin n => (j.val:Cycle n)) neg
lemma addr_inj (n : ℕ) : Function.Injective (addr (n:=n)) := by
  have h (j : Fin n) : (j.val:Cycle n).val = j.val := ZMod.val_natCast_of_lt (by omega)
  intro a b e
  have k := congrArg ZMod.val e
  rcases a with a|a <;> rcases b with b|b <;>
    simp only [addr,Sum.elim_inl,Sum.elim_inr,h,neg_val] at k
  · exact congrArg Sum.inl (Fin.ext k)
  · omega
  · omega
  · exact congrArg Sum.inr (Fin.ext (by omega))

def equiv (n : ℕ) : Fin n ⊕ Fin (n+1) ≃ Cycle n := Equiv.ofBijective addr
  ((Fintype.bijective_iff_injective_and_card _).mpr ⟨addr_inj n,by
    rw [Fintype.card_sum,Fintype.card_fin,Fintype.card_fin,ZMod.card];omega⟩)

lemma cycle_sum {A : Type*} [AddCommMonoid A] (f : Cycle n → A) :
    ∑ a, f a = ∑ j : Fin n, f j.val + ∑ p : Fin (n+1), f (neg p) := by
  rw [←Equiv.sum_comp (equiv n) f,Fintype.sum_sum_type]
  rfl

def inside (n : ℕ) : Whole n →ₗ[ℝ] Field n where
  toFun f := fun b j => f b j.val
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def outside (n : ℕ) : Whole n →ₗ[ℝ] Field (n+1) where
  toFun f := fun b p => f b (neg p)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def read (L n : ℕ) (k : ℤ) (a : Cycle n) (x y : ℝ) : ℂ :=
  ψ L n (k/L) 0 * χ n k a * evaluate (k/L) x y

def full (L n : ℕ) (k : ℤ) : Whole n →ₗ[ℝ] ℝ where
  toFun f := (∑ a, read L n k a (f true a) (f false a)).re
  map_add' f g := by
    simp only [read,Pi.add_apply,evaluate,linFrequency,Complex.ofReal_add,mul_add,
      sum_add_distrib,Complex.add_re]
    ring
  map_smul' c f := by
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply,Complex.re_sum,mul_sum]
    apply sum_congr rfl
    intro j _
    rw [←Complex.re_ofReal_mul]
    apply congrArg Complex.re
    unfold read evaluate linFrequency
    push_cast
    ring

def external (L n : ℕ) (k : ℤ) (f : Field (n+1)) : ℝ :=
  (∑ p, read L n k (neg p) (f true p) (f false p)).re

theorem decompose (lp : 0 < (L:ℝ)) (k : ℤ) (f : Whole n) :
    full L n k f = observe L n (k/L) (inside n f) + external L n k (outside n f) := by
  change (∑ a, read L n k a _ _).re = _
  rw [cycle_sum,Complex.add_re]
  congr 1
  change _ = (∑ j : Fin n, ψ L n (k/L) j * evaluate (k/L) (f true j.val) (f false j.val)).re
  apply congrArg Complex.re
  apply sum_congr rfl
  intro j _
  rw [ψ_eq lp n k j]
  rfl

end
end SphericalDesigns.Construction.Bridge


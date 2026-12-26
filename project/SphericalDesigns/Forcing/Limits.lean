import SphericalDesigns.Forcing.Inner

/-! Two uniform estimates away from the poles. Large shifts are
priced against the global envelope, the other shifts against the
smaller envelope available at distances at least 64. -/
namespace SphericalDesigns.Construction.Forcing
open Finset Projector Multipliers Stencil SphericalDesigns.VerifiedDot
noncomputable section
set_option maxHeartbeats 1800000
set_option maxRecDepth 65536
set_option exponentiation.threshold 100000

def coarse (k : ℕ) : ℕ := if k=0 then 5 else if 16 ≤ k then 16 else 2
def fine (k : ℕ) : ℕ :=
  match k with
  | 0 => 1000000
  | 1 => 1000
  | 2 => 4000
  | 3 => 140000
  | 4 => 60000
  | 5 => 7000
  | 6 => 2000
  | 7 => 200
  | 8 => 20
  | 9 => 2
  | _ => if 16 ≤ k then 10000 else 1

def Physical (i : Fin 26) (W : Limits) (p : ℕ) :=
  let z := Arc.sourceBox i 128
  (∀ k : Fin 16, ∀ d : Fin 129, envelope W k.val d.val ≤ (coarse k.val:ℤ)*10^9 ∧
    (64 ≤ d.val → envelope W k.val d.val ≤ (fine k.val:ℤ)*1000)) ∧
  z.xl ≤ -7610000 ∧ 7610000 ≤ z.xu ∧ z.yl ≤ -18100000 ∧ 18100000 ≤ z.yu ∧ um p ≤ 3/2
instance (i : Fin 26) (W : Limits) (p : ℕ) : Decidable (Physical i W p) := by
  unfold Physical;dsimp only;infer_instance

def size (T : Bank) (m : Family) (s : Bool) (j : ℕ) :=
  |raw (T m s).w j| + raw (T m s).d j
def factor (b : Bool) (k j : ℕ) : ℤ :=
  if 64 ≤ j ∧ j ≤ 192 then (if b then (fine k:ℤ) else 0) else (coarse k:ℤ)*10^6
def amount (T : Bank) (s b : Bool) (k j : ℕ) :=
  size T (family k) s (j+1) * factor b k (j+1)

def cost (T : Bank) (s b : Bool) : ℤ :=
  (spend (fun k => (spend (fun j => (amount T s b k j,0)) 255)) 18).1
def cap (s b : Bool) : ℤ :=
  if b then (if s then 607*10^15 else 18*10^17) else 10^14

def Middle (T : Bank) :=
  (∀ s b, cost T s b ≤ cap s b) ∧ (∀ s, ∀ j : Fin 64,
    size T none s j.val + 860*size T (some .pulse) s j.val ≤ 2*10^8)
instance (T : Bank) : Decidable (Middle T) := by unfold Middle;infer_instance

variable {L n j k p : ℕ} {i : Fin 26} {T : Bank} {W : Limits}

lemma budget (h : Middle T) (s b : Bool) :
    (∑ k ∈ range 18, ∑ j ∈ range 255, (amount T s b k j:ℝ)) ≤ (cap s b:ℝ) := by
  have u := h.1 s b
  simp only [cost,spend_eq] at u
  exact_mod_cast u

lemma size_ok (h : Accuracy L n T) (m : Family) (s : Bool) {l : ℤ} (hl : |l| ≤ 128) :
    10^11*|Multipliers.c L n m s l| ≤ (size T m s (l+128).toNat:ℝ) := by
  rw [size,Int.cast_add,Int.cast_abs,←abs_of_pos (show 0 < (10:ℝ)^11 by norm_num),←abs_mul]
  rw [add_comm,←sub_le_iff_le_add]
  exact (abs_sub_abs_le_abs_sub ..).trans (accurate_scaled h m s hl)

lemma factors_nonneg (b : Bool) (k j : ℕ) : 0 ≤ factor b k j := by
  rw [factor];split_ifs <;> positivity

lemma family_cap (k : ℕ) :
    0 ≤ Multipliers.radius (family k) ∧ Multipliers.radius (family k) ≤ 32*10^16 := by
  unfold family
  split_ifs <;> norm_num [Multipliers.radius,Transform.major]

lemma cost_sum :
    (∑ k ∈ range 18, (coarse k:ℝ)*Multipliers.radius (family k)) ≤ 13*10^18 := by
  have u : (∑ k ∈ range 18, (coarse k:ℕ)*Multipliers.radius (family k)) =
      (5:ℝ)*(23*10^16)+15*2*(32*10^16)+2*16*(7*10^16) := by
    norm_num [sum_range_succ,coarse,family,Multipliers.radius,Transform.major]
  exact u.trans_le (by norm_num)

end
end SphericalDesigns.Construction.Forcing

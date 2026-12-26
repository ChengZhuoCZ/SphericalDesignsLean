import SphericalDesigns.Gram.Channels
import SphericalDesigns.Moments.Target

/-! Exact integer products with the signed weight applied to one side.
The two order-dependent scalings are postponed to the last sum. -/
namespace SphericalDesigns.Construction.Gram
open Finset Low
set_option maxHeartbeats 2000000
set_option maxRecDepth 24576

abbrev Data := ℕ → Jets
def Valid (F : Data) := ∀ d < 304, Accurate d (F d)

namespace Spec

variable (S : Spec) (F : Data)
def zpiece (d : ℕ) (e : Bool) (p i k : ℕ) :=
  (S.w d e p*sample d (F d) e p i)*sample d (F d) e p k

def zgroup (d : ℕ) (e : Bool) (i k : ℕ) :=
  accum (fun p => S.zpiece F d e p i k) 17

def zdir (e : Bool) (i k : ℕ) :=
  accum (fun d => S.zgroup F d e i k) (endAt S.r)

def zsum (m i k : ℕ) :=
  10^5*(Moments.orderSq m * S.zdir F true i k + S.zdir F false i k)

noncomputable section

def goal (T : Moments.Family) (m i j : ℕ) := S.zsum F m i (Moments.col i j) -
  Moments.rhs T S.r m i j

variable {F} {d p i k j : ℕ}

lemma rank_one {x y u v c w : ℝ}
    (a : |u| ≤ 10^6) (b : |v| ≤ 10^6) (g : |x| ≤ 200000) (t : |c| ≤ 10^16)
    (dx : |u-x| ≤ 3/10^48) (dy : |v-y| ≤ 3/10^48) (dw : |w-c| ≤ 1/10^32) :
    |w*u*v-c*(x*y)| ≤ 2/10^20 := by
  rw [show w*u*v-c*(x*y)=(w-c)*u*v+c*((u-x)*v+x*(v-y)) by ring]
  refine (abs_add_le ..).trans ?_
  rw [abs_mul,abs_mul,abs_mul]
  have e := abs_add_le ((u-x)*v) (x*(v-y))
  rw [abs_mul,abs_mul] at e
  exact (add_le_add (mul_le_mul (mul_le_mul dw a (abs_nonneg _) (by norm_num)) b
    (abs_nonneg _) (by positivity)) (mul_le_mul t (e.trans
      (add_le_add (mul_le_mul dx b (abs_nonneg _) (by norm_num))
        (mul_le_mul g dy (abs_nonneg _) (by norm_num)))) (abs_nonneg _) (by norm_num))).trans
    (by norm_num)

lemma piece_error (h : Accurate d (F d)) (e : Bool) (u : p < 17) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    |Moments.decode (S.zpiece F d e p i k)-S.piece d e p i k| ≤ 2/10^20 := by
  have a := rank_one (h.approx_bound e u hi) (h.approx_bound e u hk)
    (h.column_bound e u hi) (S.cost_bound h.small e p)
    (h.sample_error e u hi) (h.sample_error e u hk) (S.w_error d e p)
  unfold Moments.decode zpiece piece
  push_cast
  unfold approx at a
  convert a using 2
  ring

lemma group_error (h : Accurate d (F d)) (e : Bool) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    |Moments.decode (S.zgroup F d e i k) - S.group d e i k| ≤ 34/10^20 := by
  rw [Moments.decode,zgroup,accum_eq,Int.cast_sum,Finset.sum_div,group,←sum_sub_distrib]
  exact (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (2:ℝ)/10^20)
    (fun p l => S.piece_error h e (mem_range.mp l) hi hk)).trans (by norm_num))

lemma dir_error (v : Valid F) (e : Bool) (hi : i ≤ 2160) (hk : k ≤ 2160) :
    |Moments.decode (S.zdir F e i k)-S.direction e i k| ≤ 2/10^16 := by
  rw [Moments.decode,zdir,accum_eq,Int.cast_sum,Finset.sum_div,direction,←sum_sub_distrib]
  refine (abs_sum_le_sum_abs ..).trans ((sum_le_sum (g:=fun _ => (34:ℝ)/10^20)
    (fun d l => S.group_error (v d ((mem_range.mp l).trans_le (Arc.max_end S.r))) e hi hk)).trans ?_)
  have u : (endAt S.r:ℝ) ≤ 304 := by exact_mod_cast Arc.max_end S.r
  rw [sum_const,card_range,nsmul_eq_mul]
  linarith only [u]

lemma real_sum (F : Data) (m i k : ℕ) :
    Moments.rescale m (S.zsum F m i k) = Moments.decode (S.zdir F true i k) +
      Moments.decode (S.zdir F false i k)/((m:ℝ)+1)^2 := by
  unfold Moments.rescale zsum Moments.denominator Moments.decode Moments.orderSq
  push_cast
  field_simp
  ring

theorem precision {T : Moments.Family} (t : ∀ r, Moments.Pieces r (T r))
    (v : Valid F) (m : ℕ) (hc : Moments.col i j ≤ 2160) :
    |Moments.rescale m (S.goal F T m i j) - S.form m i (Moments.col i j)| ≤ 5/10^16 := by
  have r := Moments.rhs_precision t S.r m hc
  have hi : i ≤ 2160 := by unfold Moments.col at hc;omega
  have a := S.dir_error v true hi hc
  have b := S.dir_error v false hi hc
  rw [goal,show ∀ u w, Moments.rescale m (u-w) = Moments.rescale m u - Moments.rescale m w from
    fun u w => by simp [Moments.rescale,sub_div],real_sum,form_eq,sub_sub_sub_comm,add_sub_add_comm,
    ←sub_div]
  refine (abs_sub ..).trans ((add_le_add ((abs_add_le ..).trans (add_le_add a ?_)) r).trans
    (by norm_num : (2:ℝ)/10^16+2/10^16+1/10^32 ≤ 5/10^16))
  rw [abs_div,abs_of_nonneg (sq_nonneg ((m:ℝ)+1))]
  exact (div_le_self (abs_nonneg _) (one_le_pow₀ (le_add_of_nonneg_left (Nat.cast_nonneg _)))).trans b

end
end Spec
end SphericalDesigns.Construction.Gram

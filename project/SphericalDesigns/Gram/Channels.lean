import SphericalDesigns.Gram.Sample

/-! A sum over the two channel labels per direction is a sum of
seventeen signed rank-one matrices. Index 15 is the ordinary mean,
index 16 is the normalized difference. -/
namespace SphericalDesigns.Construction.Gram.Spec
open Finset Arc Low
noncomputable section
set_option maxHeartbeats 1700000

variable (S : Spec)

def piece (d : ℕ) (e : Bool) (p i k : ℕ) :=
  (S.cost d e p:ℝ) * (column d e p i * column d e p k)

def group (d : ℕ) (e : Bool) (i k : ℕ) :=
  ∑ p ∈ range 17, S.piece d e p i k

def direction (e : Bool) (i k : ℕ) :=
  ∑ d ∈ range (endAt S.r), S.group d e i k

def form (m : ℕ) : Bessel.Matrix :=
  aggregate (labels S.r) (plan S.r S.a S.h S.tuning) S.r m

lemma base_column (d : ℕ) (e b : Bool) (p i : ℕ) :
    (S.channel d e b).column 0 p i = Y d e p i := by
  obtain ⟨h,g,_⟩ := S.channel_box d e b
  rw [Row.column,h,g,Y]

lemma nominal_eq (d : ℕ) (e b : Bool) (i k : ℕ) :
    let p := if b then 16 else 15
    S.piece d e p i k = (S.channel d e b).weight * Arc.outer ((S.channel d e b).main 0) i k := by
  have u (p) (h : 15 ≤ p) (q : (p == 16) = b) :
      S.piece d e p i k = (S.channel d e b).weight *
        (combination ((box d).g b) (fun r => Y d e r i) *
        combination ((box d).g b) (fun r => Y d e r k)) := by
    simp only [piece,cost,column,if_neg (not_lt.mpr h),q,weight_cast]
  intro p
  rw [u p (by unfold p;split <;> decide) (by cases b <;> rfl)]
  by_cases z : d = 0 ∧ b
  · have t : (S.channel d e b).W = 0 := by simp [channel,plan,z]
    simp [Row.weight,t]
  · have t : (S.channel d e b).diff = b := by simp [channel,plan,z]
    simp only [Row.main,Arc.outer,t,(S.channel_box d e b).1,S.base_column]

lemma penalty_eq (d : ℕ) (e : Bool) (i k : ℕ) :
    ∑ p ∈ range 15, S.piece d e p i k =
      -(∑ p ∈ count, (S.channel d e false).price p * Arc.outer ((S.channel d e false).column 0 p) i k)
      -(∑ p ∈ count, (S.channel d e true).price p * Arc.outer ((S.channel d e true).column 0 p) i k) := by
  rw [count,←sum_neg_distrib,←sum_sub_distrib]
  apply sum_congr rfl
  intro p hp
  simp only [piece,cost,column,if_pos (mem_range.mp hp),Rat.cast_neg,Rat.cast_add,
    price_cast,Arc.outer,base_column]
  ring

theorem group_eq (d : ℕ) (e : Bool) (i k : ℕ) :
    S.group d e i k = (S.channel d e false).matrix 0 i k + (S.channel d e true).matrix 0 i k := by
  have h := S.nominal_eq d e false i k
  have q := S.nominal_eq d e true i k
  simp only [Bool.false_eq_true,if_false,if_true] at h q
  rw [group,sum_range_succ,sum_range_succ,S.penalty_eq,h,q,Row.matrix,Row.matrix]
  ring

lemma at_order (d : ℕ) (e : Bool) (m i k : ℕ) :
    two (fun b => (S.channel d e b).matrix m i k) = Arc.factor m e ^ 2*S.group d e i k := by
  rw [two,matrix_scale _ m,matrix_scale (S.channel d e true) m,
    (S.channel_box d e false).2.1,(S.channel_box d e true).2.1,group_eq,mul_add]

theorem form_eq (m i k : ℕ) : S.form m i k = S.direction true i k +
    S.direction false i k/((m:ℝ)+1)^2 - Bessel.targetMatrix S.r m i k := by
  rw [form,aggregate,total]
  simp_rw [both_eq]
  simp only [two]
  have h (d) (e) : (plan S.r S.a S.h S.tuning (d,e,false)).matrix m i k +
      (plan S.r S.a S.h S.tuning (d,e,true)).matrix m i k =
      Arc.factor m e ^ 2*S.group d e i k := S.at_order d e m i k
  simp_rw [h]
  simp only [Arc.factor,Bool.false_eq_true,if_false,if_true,invOrder,one_pow,one_mul,
    sum_add_distrib,←mul_sum,direction]
  rw [inv_pow,div_eq_mul_inv]
  ring

end
end SphericalDesigns.Construction.Gram.Spec

import SphericalDesigns.TransitionMass
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Finset
noncomputable section
set_option maxHeartbeats 800000
def α : ℝ := π/2018
def ideal (j:ℕ) : ℝ := 2*910116*sin α*sin ((4*(j:ℝ)+3)*α)
def cumulative (q:ℕ) : ℝ := ∑ j ∈ Finset.range q, ideal j
lemma αpos : 0<α := by unfold α;positivity
lemma cospos : 0<cos α := by apply cos_pos_of_mem_Ioo;constructor <;> unfold α <;> linarith only[pi_pos]
/-- Source p.2–6 nominal mass, every prefix. In particular no
summed numerical errors from 504 independently approximated products. -/
theorem telescoping (q:ℕ) :
  cumulative q=910116*(cos α-cos ((4*(q:ℝ)+1)*α))/(2*cos α) := by
 induction q with
 | zero => simp[cumulative]
 | succ q ih =>
   change (∑j ∈ range (q+1), ideal j)=_
   rw[sum_range_succ,←show cumulative q=(∑j ∈ range q,ideal j) from rfl,ih]
   have h:=Real.cos_sub_cos ((4*(q:ℝ)+1)*α) ((4*(q:ℝ)+5)*α)
   rw[show (((4*(q:ℝ)+1)*α)+((4*(q:ℝ)+5)*α))/2=(4*(q:ℝ)+3)*α by ring,
      show (((4*(q:ℝ)+1)*α)-((4*(q:ℝ)+5)*α))/2= -(2*α) by ring,
      sin_neg,sin_two_mul] at h
   simp only[Nat.cast_succ];rw[show 4*((q:ℝ)+1)+1=4*(q:ℝ)+5 by ring]
   unfold ideal
   field_simp [cospos.ne'];ring_nf at h ⊢;linarith only[h]
lemma complementary (q:ℕ)(hq:q≤504) : cumulative (504-q)=910116-cumulative q:=by
 rw[telescoping,telescoping,Nat.cast_sub hq]
 have eq:(4*((504:ℝ)-q)+1)*α=π-(4*(q:ℝ)+1)*α:=by unfold α;ring
 norm_num only[Nat.cast_ofNat];rw[eq,Real.cos_pi_sub];field_simp [cospos.ne'];ring
lemma half : cumulative 252=455058:=by
 have h:=complementary 252 (by decide)
 change cumulative 252=910116-cumulative 252 at h;linarith
lemma total : cumulative 504=910116:=by
 have h:=complementary 0 (by decide);simpa [cumulative] using h
#print axioms telescoping
#print axioms complementary
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

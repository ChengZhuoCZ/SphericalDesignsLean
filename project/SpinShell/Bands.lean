import Mathlib.Tactic
namespace SphereCert.SpinShell
set_option maxHeartbeats 1400000
noncomputable section
structure Band where
 left : ℝ
 mid : ℝ
 right : ℝ
/-- Unnormalized Clebsch three-band column and a complementary column. Here u=k+1,
v=N−k+1, so u+v=N+2 is precisely 2ℓ, including either endpoint. -/
def TB (c s u v:ℝ) : Band :=
 ⟨-s*Real.sqrt v*Real.sqrt (v+1), 2*c*Real.sqrt u*Real.sqrt v,
   s*Real.sqrt u*Real.sqrt (u+1)⟩
def WB (c s u v:ℝ) : Band :=
 ⟨-s*Real.sqrt v*Real.sqrt (u-1), c*(u-v), -s*Real.sqrt u*Real.sqrt (v-1)⟩
def bb0 (x y:Band) : ℝ:=x.left*y.left+x.mid*y.mid+x.right*y.right
def bb1 (x y:Band) : ℝ:=x.mid*y.left+x.right*y.mid
def bb2 (x y:Band) : ℝ:=x.right*y.left

theorem band0 (c s u v:ℝ)(hu:1≤u)(hv:1≤v)(circle:c^2+s^2=1):
 bb0 (TB c s u v) (TB c s u v)+bb0 (WB c s u v) (WB c s u v)=(u+v)^2:=by
  unfold bb0 TB WB;dsimp only
  have hu0:0≤u:=by linarith
  have hv0:0≤v:=by linarith
  have hp:0≤1+u:=by linarith
  have hm:0≤(-1)+u:=by linarith
  have jp:0≤1+v:=by linarith
  have jm:0≤(-1)+v:=by linarith
  ring_nf
  simp only[Real.sq_sqrt hu0,Real.sq_sqrt hv0,Real.sq_sqrt hp,
    Real.sq_sqrt hm,Real.sq_sqrt jp,Real.sq_sqrt jm]
  linear_combination (u+v)^2*circle

theorem band1 (c s u v:ℝ)(hu:1≤u)(hv:2≤v):
 bb1 (TB c s u v) (TB c s (u+1) (v-1))+
 bb1 (WB c s u v) (WB c s (u+1) (v-1))=0:=by
  unfold bb1 TB WB;dsimp only
  simp only[add_sub_cancel_right,sub_add_cancel]
  have up:0≤1+u:=by linarith
  have v0:0≤v:=by linarith
  ring_nf
  simp only[Real.sq_sqrt up,Real.sq_sqrt v0]
  ring

theorem band2 (c s u v:ℝ):
 bb2 (TB c s u v) (TB c s (u+2) (v-2))+
 bb2 (WB c s u v) (WB c s (u+2) (v-2))=0:=by
  unfold bb2 TB WB;dsimp only
  rw[show v-2+1=v-1 by ring,show u+2-1=u+1 by ring]
  ring
/-- The padded complementary matrix has zero rows beyond the ordinary end
indices. The extension never discards the new ±ℓ row of T. -/
theorem complement_ends (c s u v:ℝ) :
 (WB c s 1 v).left=0 ∧ (WB c s u 1).right=0:=by simp[WB]
#print axioms band0
#print axioms band1
#print axioms band2
end
end SphereCert.SpinShell

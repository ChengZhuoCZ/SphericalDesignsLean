import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.Box954.PhysicalBounds
import SphericalDesigns.FixedPoint
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Set Real Transition.Geom
noncomputable section
set_option maxHeartbeats 900000
abbrev Params:=Bool→Fin 504→ℝ
def lowParams:Params:=fun c j=>(rangeB (classIx c) (distIx j).val).1
def highParams:Params:=fun c j=>(rangeB (classIx c) (distIx j).val).2
def chartCell:Set Params:=Icc lowParams highParams
lemma low_le_high:lowParams≤highParams:=by
 have v:∀(c:Fin 2)(d:Fin 126),(rangeB c.val d.val).1≤(rangeB c.val d.val).2:=by decide +kernel
 intro c j
 exact (Rat.cast_le (K:=ℝ)).2 (v ⟨classIx c,by cases c <;>decide⟩ (distIx j))
theorem chart_compact:IsCompact chartCell:=isCompact_Icc
theorem chart_convex:Convex ℝ chartCell:=convex_Icc ..
theorem chart_nonempty:chartCell.Nonempty:=Set.nonempty_Icc.mpr low_le_high
theorem in_physical{q:Params}(inside:q∈chartCell)(j:Fin 504):
 (atRing (Tables.grid sourceIndex) (distIx j)).represented (q true j) (q false j):=
 same_physical_bounds _ _ _ (inside.1 true j) (inside.2 true j) (inside.1 false j) (inside.2 false j)
def physicalSpread(j:Fin 504)(x y:ℝ):ℝ:= sqrt (1/4+2*siteV j x y-(siteZ j x)^2)
theorem spread_shape (j:Fin 504){x y:ℝ}(h:(atRing (Tables.grid sourceIndex) (distIx j)).represented x y):
 (physicalSpread j x y)^2=1/4+2*siteV j x y-(siteZ j x)^2:=by
 unfold physicalSpread;apply Real.sq_sqrt
 by_cases z:(distIx j).val=0
 · rw[siteV,if_pos z];ring_nf;exact le_refl _
 · have p:=Raw.physical _ (Tables.all_grid sourceIndex (distIx j)) (Nat.pos_of_ne_zero z) h (original_lower j) (original_top j)
   change 1/4000<1/4+2*(y/(mass j.val:ℝ))-(x/(mass j.val:ℝ))^2 ∧ _ at p
   unfold siteV;rw[if_neg z];exact (by norm_num: (0:ℝ)≤1/4000).trans p.1.le
lemma continuous_spread {T:Type*}[TopologicalSpace T](j:Fin 504){x y:T→ℝ}
 (hx:Continuous x)(hy:Continuous y):Continuous (fun t=>physicalSpread j (x t) (y t)):=by
 have z:Continuous (fun t=>siteZ j (x t)):=hx.div_const _
 have v:Continuous (fun t=>siteV j (x t) (y t)):=by
   unfold siteV;split_ifs
   · exact ((z.pow 2).sub continuous_const).div_const _
   · exact hy.div_const _
 exact Real.continuous_sqrt.comp ((continuous_const.add (continuous_const.mul v)).sub (z.pow 2))
#print axioms chart_compact
#print axioms chart_convex
#print axioms spread_shape
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

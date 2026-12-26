import SphericalDesigns.SourceSolve954.Geometry
import SphericalDesigns.SourceSolve954.CoreNorm
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Full Finset Real Complex
noncomputable section
set_option maxHeartbeats 800000
set_option maxRecDepth 20000
/-- The input gauge of the two-pole convolution: the periodic shift must represent
an actual latitude label, otherwise it contributes zero. -/
def lookupN(row:ℤ)(c:Bool)(k:ℤ):Option Node:=
 let z:ℕ:=((row-k)%1009).toNat
 if hz:z<middle 4+250 then some (given c ⟨z,hz⟩) else none
def liftInput(row:ℤ)(u:Node→ℝ)(c:Bool)(k:ℤ):ℂ:=
 match lookupN row c k with
 | none=>0
 | some i=>(sgn i*u i:ℝ)
lemma lift_bound(row:ℤ)(u:Node→ℝ)(c:Bool)(k:ℤ):‖liftInput row u c k‖≤‖u‖:=by
 unfold liftInput;split
 · simpa using norm_nonneg u
 · rename_i i _;rw[Complex.norm_real,Real.norm_eq_abs,abs_mul,abs_sgn,one_mul];exact norm_le_pi_norm u i
lemma lift_dist(row:ℤ)(u v:Node→ℝ)(c:Bool)(k:ℤ):‖liftInput row u c k-liftInput row v c k‖≤‖u-v‖:=by
 unfold liftInput;split
 · simp[norm_nonneg]
 · rename_i i _;rw[←Complex.ofReal_sub,←mul_sub,Complex.norm_real,Real.norm_eq_abs,abs_mul,abs_sgn,one_mul];exact norm_le_pi_norm (u-v) i
def body (c:Bool)(row:ℤ)(u:Node→ℝ):ℂ:=
 action c true (liftInput row u true)+action c false (liftInput row u false)
def approximateBody (c:Bool)(row:ℤ)(v:I250→ℝ):ℂ:=
 finiteAct c true (liftInput row (northExtend v) true)+finiteAct c false (liftInput row (northExtend v) false)
theorem body_error (c:Bool)(row:ℤ)(u:Node→ℝ)(v:I250→ℝ){e peak:ℝ}
 (he:‖u-northExtend v‖≤e)(hp:‖northExtend v‖≤peak):
 ‖body c row u-approximateBody c row v‖≤(42/100000000)*(peak+e)+6341/1000*e:=by
 apply projected_source
 · intro d j;apply (lift_bound ..).trans;apply (norm_le_norm_sub_add u (northExtend v)).trans;linarith only[he,hp]
 · intro d j _;exact (lift_dist ..).trans he
 · exact (norm_nonneg _).trans he
/-- Last northern index in the negative half-interval is −124, not −125.
These equalities are semantic, not assumptions on a mirror solution. -/
def northIx(c:Bool)(j:ℕ)(h:j<125):I250:=⟨j+(if c then 0 else 125),by cases c <;>simp <;> omega⟩
def innerData(c:Bool)(v:I250→ℝ)(k:ℤ):ℝ:=if h:(-k).toNat<125 ∧ k≤0 then v (northIx c (-k).toNat h.1) else 0
theorem row0_formula(c:Bool)(v:I250→ℝ)(k:ℤ)(hk:k∈retained 125):
 liftInput 0 (northExtend v) c k=(innerData c v k:ℂ):=by
 have bound:=mem_Ico.mp hk;change -(125:ℤ)≤k ∧ k<125 at bound
 unfold liftInput lookupN innerData
 by_cases q:k≤0
 · have modno:(0-k)%1009= -k:=by rw[zero_sub,Int.emod_eq_of_lt (by omega) (by omega)]
   simp only[modno,show (-k).toNat<middle 4+250 by have m:=g_id;omega,↓reduceDIte]
   unfold given
   by_cases lo:(-k).toNat<125
   · simp [lo,q,sgn,northExtend,northIx]
   · have hi:¬middle 4+125≤(-k).toNat:=by have m:=g_id;omega
     simp [lo,hi,q,sgn,northExtend]
 · have g:(0-k)%1009=1009-k:=by omega
   simp only[g,show ¬(1009-k).toNat<middle 4+250 by have m:=g_id;omega,↓reduceDIte,q,and_false,↓reduceIte,Complex.ofReal_zero]
theorem south_missing(c:Bool)(v:I250→ℝ)(k:ℤ)(hk:k∈retained 125):
 liftInput 504 (northExtend v) c k=0:=by
 have bound:=mem_Ico.mp hk;change -(125:ℤ)≤k ∧ k<125 at bound
 have e:(504-k)%1009=504-k:=Int.emod_eq_of_lt (by omega) (by omega)
 unfold liftInput lookupN;rw[e]
 by_cases z:(504-k).toNat<middle 4+250
 · simp only[z,↓reduceDIte];unfold given;rw[dif_neg (by change ¬(504-k).toNat<125;omega)];split <;> simp[sgn,northExtend]
 · simp[z]
#print axioms body_error
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve

import SphericalDesigns.SourceSolve954.PhysicalAnchors
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full EndpointMatrix
noncomputable section
set_option maxHeartbeats 950000
def wholeBody(c:Bool)(row:ℤ)(v:Node→ℝ):ℂ:=
 finiteAct c true (liftInput row v true)+finiteAct c false (liftInput row v false)
/-- Both end blocks and all middle labels can be nonzero. Does NOT
identify the end data or discard the middle. -/
theorem solve_all(v y b:Node→ℝ){e δ p:ℝ}
 (res:‖reference 4 v-b‖≤e)(src:‖y-b‖≤δ)(peak:‖v‖≤p):
 ∃u:Node→ℝ,trueOperator 4 u=y ∧ ‖u-v‖≤(295/100)*(e+δ+421/10^9*p):=by
 obtain ⟨R,hr,hl,cap,_⟩:=true50 4
 have hRV:R (trueOperator 4 v)=v:=by change (R*trueOperator 4) v=v;rw[hl];rfl
 have op:‖reference 4 v-trueOperator 4 v‖≤421/10^9*p:=
  ((reference 4-trueOperator 4).le_opNorm v).trans (mul_le_mul full_reference peak (norm_nonneg _) (by norm_num))
 have est:‖y-trueOperator 4 v‖≤e+δ+421/10^9*p:=by
  calc
  _ ≤ ‖y-b‖+‖b-reference 4 v‖+‖reference 4 v-trueOperator 4 v‖:=
    (thru _ (reference 4 v) _).trans (add_le_add_right (thru _ b _) _)
  _ ≤ _:=by rw[norm_sub_rev b];linarith only[src,res,op]
 refine ⟨R y,?_,?_⟩
 · change (trueOperator 4*R) y=y;rw[hr];rfl
 · change ‖R y-v‖≤_;rw[←hRV,←ContinuousLinearMap.map_sub]
   exact (R.le_opNorm _).trans (mul_le_mul cap est (norm_nonneg _) (by norm_num))
theorem all_body_error(c:Bool)(row:ℤ)(u v:Node→ℝ){e p:ℝ}(close:‖u-v‖≤e)(peak:‖v‖≤p):
 ‖body c row u-wholeBody c row v‖≤42/100000000*(p+e)+6341/1000*e:=by
 unfold body wholeBody
 apply projected_source (x:=liftInput row u) (y:=liftInput row v)
 · intro d j;apply (lift_bound ..).trans;apply (norm_le_norm_sub_add u v).trans;linarith only[close,peak]
 · intro d j _;exact (lift_dist ..).trans close
 · exact (norm_nonneg _).trans close
/-- One full exterior certificate controls every real physical index simultaneously.
The projection is applied to all three sources, not just a northern fit. -/
theorem projected_baseline(v y b:Node→ℝ)(src approx:Bool→ℤ→ℂ){e δ p h:ℝ}
 (res:‖reference 4 v-b‖≤e)(rd:‖y-b‖≤δ)(peak:‖v‖≤p)
 (direct:∀c j,‖src c j-approx c j‖≤h):
 ∃u:Node→ℝ,trueOperator 4 u=y ∧ ∀c (j:PhysicalSite),
   ‖(src c j+body c j u)-(approx c j+wholeBody c j v)‖≤
    h+42/100000000*(p+(295/100)*(e+δ+421/10^9*p))+6341/1000*((295/100)*(e+δ+421/10^9*p)):=by
 obtain ⟨u,ok,close⟩:=solve_all v y b res rd peak
 refine ⟨u,ok,fun c j=>?_⟩
 rw[show src c j+body c j u-(approx c j+wholeBody c j v)=src c j-approx c j+(body c j u-wholeBody c j v) by ring]
 exact (norm_add_le ..).trans ((add_le_add (direct c j) (all_body_error c j u v close peak)).trans (by linarith))
#print axioms projected_baseline
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve

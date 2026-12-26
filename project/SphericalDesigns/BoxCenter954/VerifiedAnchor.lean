import SphericalDesigns.BoxCenter954.VerifiedBase
import SphericalDesigns.SourceSolve954.PhysicalAnchors
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Finset Real Complex BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1150000
def asExt(j:Fin 504):Fin 505:=⟨j.val,by omega⟩
lemma actual_pulse(c:Bool)(j:Fin 504):
 baseA c (asExt j)=(nulR[ix c*504+j.val]!:ℝ)/10^12:=by
 have h:=pulse_dict j c
 rw[h];unfold baseA sourcePulse asExt
 split_ifs <;> simp only[number,Int.cast_zero,zero_div]
lemma true_anchor_identity(c:Bool)(j:Fin 504):
 anchorWord c (asExt j)=(wes (classIx c) j.val:ℝ):=by
 have a:=term_real 1 c j
 change (approximateBody c (j.val:ℤ) (sol Av)).re=(convAt 1 (ix c) j.val:ℝ)/(2^48*10^12) at a
 rw[finite_source_rows (by positivity) (by omega)] at a
 have he(z:ℤ):(((z:ℂ)/(2^48*10^12)).re:ℝ)=(z:ℝ)/(2^48*10^12):=by
  have eq:(z:ℂ)/(2^48*10^12)=(((z:ℝ)/(2^48*10^12):ℝ):ℂ):=by push_cast;rfl
  rw[eq,Complex.ofReal_re]
 rw[he] at a
 have ax:=anchor_words (ixFin c) j
 change (wes (classIx c) j.val:ℝ)=_ at ax
 unfold anchorWord
 rw[actual_pulse,ax]
 exact (add_comm _ _).trans (congrArg (fun z:ℝ=>z+(nulR[ix c*504+j.val]!:ℝ)/10^12) a)
/-- The actual common null response simultaneously satisfies both pole constraints
and is close to the signed decoded tabulation at every physical row. -/
theorem verified_physical_anchor :∃v:Node→ℝ,trueOperator 4 v=wrappedPulse ∧
  (1087/10^6:ℝ)<physRow false 0 v ∧ |physRow false 503 v|≤45/10^8 ∧
   ∀c (j:Fin 504),|physRow c j v-(wes (classIx c) j.val:ℝ)|≤(ea:ℝ):=by
 obtain ⟨v,hv,hd,hb⟩:=physical_diagonal
 obtain ⟨u,hu,hclose⟩:=null_full_solve
 obtain ⟨R,_,left,_,_⟩:=true50 4
 have he:v=u:=by
  have h:=congrArg (fun x=>R x) (hv.trans hu.symm)
  change (R*trueOperator 4) v=(R*trueOperator 4) u at h
  rw[left] at h;exact h
 subst u
 refine ⟨v,hv,hd,hb,?_⟩
 intro c j;rw[←true_anchor_identity]
 simpa only[physRow,anchorActual,asExt,ea,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using anchored_profile hclose c (asExt j)
#print axioms verified_physical_anchor
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords

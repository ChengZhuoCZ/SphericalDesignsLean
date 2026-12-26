import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.BoxCenter954.Physical
import SphericalDesigns.BoxCenter954.Decoded
import SphericalDesigns.Mass954.RoundedBase
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Finset Real Complex BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
lemma ix_class(c:Bool):ix c=classIx c:=rfl
def ixFin(c:Bool):Fin 2:=⟨ix c,by cases c <;>decide⟩
lemma term_real(h:Fin 3)(c:Bool)(j:Fin 504):
 (wholeBody c j (refVec h)).re=(convAt h.val (ix c) j.val:ℝ)/(2^48*10^12):=by
 rw[physical_product]
 have v:((convAt h.val (ix c) j.val:ℤ):ℂ)/(2^48*10^12)=
    (((convAt h.val (ix c) j.val:ℝ)/(2^48*10^12):ℝ):ℂ):=by push_cast;rfl
 rw[v,Complex.ofReal_re]
lemma inWord_eq(c:Bool)(j:Fin 504):
 inWord c j=(pop (ix c) j.val):=by
 unfold inWord pop
 have h:=mass_dict ⟨j.val,by omega⟩ c
 rw[Int.emod_eq_of_lt (by positivity) (by omega),Int.toNat_natCast]
 exact h.symm
lemma polar_word(c:Bool)(j:Fin 504):
 (Polar954FFT.polarCenter c j).re=(polR[ix c*504+j.val]!:ℝ)/(16*10^12):=by
 rw[center_word];have h:=angular_dict j c
 have b:(Mass954.signedBin (j.val:ℤ)).val=j.val:=by change ((j.val:ℤ)%1024).toNat=j.val;rw[Int.emod_eq_of_lt (by positivity) (by omega),Int.toNat_natCast]
 rw[b,h];cases c <;>rfl
lemma sec_exact(j:Fin 504):
 secularNum j=(1463266740786165:ℝ)*(10^9*910116-(nomR[j.val]!:ℝ)-(nomR[j.val+1]!:ℝ))/(10^24*910116):=by
 have a:nomR[j.val]! = nom j.val:=prefix_dict ⟨j.val,by omega⟩
 have b:nomR[j.val+1]! = nom (j.val+1):=prefix_dict ⟨j.val+1,by omega⟩
 rw[a,b];unfold secularNum approxLine gainNum;push_cast;ring
lemma dcenter_word(c:Bool)(j:Fin 504):
 (dcenter c j).re=(polR[ix c*504+j.val]!:ℝ)/(16*10^12)+
     (convAt 2 (ix c) j.val:ℝ)/(2^48*10^12):=by
 unfold dcenter;rw[Complex.add_re,polar_word]
 have v:=term_real (2:Fin 3) c j
 change (approximateBody c (j.val:ℤ) (sol Pv)).re=(convAt 2 (ix c) j.val:ℝ)/(2^48*10^12) at v
 rw[v]
theorem true_center_identity(c:Bool)(j:Fin 504):roundedBasic c j=(bas (ix c) j.val:ℝ):=by
 have ext:=term_real (0:Fin 3) c j
 change (wholeBody c j proposal).re=(convAt 0 (ix c) j.val:ℝ)/(2^48*10^12) at ext
 have eq:=base_words (ixFin c) j
 change (bas (ix c) j.val:ℝ)=_ at eq
 rw[eq];unfold roundedBasic;rw[inWord_eq,ext,dcenter_word,dcenter_word,sec_exact]
 cases c <;>simp only [ixFin,ix,poleSign,sign,Bool.false_eq_true,↓reduceIte,reflSite,Fin.val_mk] <;>norm_num <;>ring
/-- Same two genuine exterior solves simultaneously supply every tabulated baseline. -/
theorem verified_baseline :∃u v:Node→ℝ,trueOperator 4 u=extMass ∧ trueOperator 4 v=wrappedDefect ∧
  ∀c (j:Fin 504),|basicField c j u v-(bas (classIx c) j.val:ℝ)|<(eB:ℝ):=by
 obtain ⟨u,v,hu,hv,h⟩:=joint_rounded_basic
 exact ⟨u,v,hu,hv,fun c j=>by rw[←ix_class,←true_center_identity];simpa only[eB,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow] using h c j⟩
#print axioms verified_baseline
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords

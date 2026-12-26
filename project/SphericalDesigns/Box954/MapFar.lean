import SphericalDesigns.Box954.FixedPhysicalData
import SphericalDesigns.Box954.Ports.TrueFar
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
lemma direction_abs(s c:Bool):|direction s c|=1:=by cases s <;>simp[direction,unit_pole]
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)(D:FixedData)
theorem far_inward (u:Node→ℝ)(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2)
 (bp:∀s,‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ))(sm:‖u‖≤(295/100)*(ext:ℝ))(c:Bool)(j:Fin 504)(jl:58≤j.val)(ju:j.val≤445):
 ((rangeB (classIx c) (min j.val (min (503-j.val) 125))).1:ℝ)<coordOut P D u c j ∧
 coordOut P D u c j<((rangeB (classIx c) (min j.val (min (503-j.val) 125))).2:ℝ):=by
 let C:Fin 2:=⟨classIx c,by cases c <;>decide⟩
 let od:=decide (252≤j.val)
 have hr:(reflSite j).val=503-j.val:=rfl
 have ref:=D.pulse c (reflSite j)
 have ps:|southPulse D.nullSol c j-poleSign c*(wes (classIx c) (503-j.val):ℝ)|≤(ea:ℝ):=by
   rw[southPulse,south_to_north,←mul_sub,abs_mul,unit_pole,one_mul];exact ref
 have nt:=complete_far P c j jl ju total
 have bnd: |(actualNL P c j).re|≤(farLimit C.val:ℝ)+(ep:ℝ):=(Complex.abs_re_le_norm _).trans nt.le
 have out: |(body c j u).re|≤(295/100)*(ext:ℝ)*(rr C.val:ℝ):=by
   have pos:0≤(rr C.val:ℝ):=by cases c <;>norm_num[C,rr,classIx]
   apply ((Complex.abs_re_le_norm _).trans (actual_body_bound c j u)).trans
   change (rr C.val:ℝ)*‖u‖≤_
   calc _ ≤ (rr C.val:ℝ)*((295/100)*(ext:ℝ)) := mul_le_mul_of_nonneg_left sm pos
        _ = _ := by ring
 have orientNear:0<(distIx j).val:=by change 0<Fast.lev j.val;unfold Fast.lev;omega
 -- The raw far certificate is symmetric in the two coordinates' signs, so
 -- its modulus permits the southern coordinate sign even when the orientation
 -- appearing in the second physical pulse is the intrinsic pole sign.
 let X:=physicalOut P D u c j
 have v:|X|≤(farBudgetQ C.val j.val:ℝ):=by
   let p:=physRow c j D.nullSol
   let q:=southPulse D.nullSol c j
   let A:=alpha P D false u
   let B:=alpha P D true u
   have a:=anchor_row (D.pulse c j) ps (actual_amplitudes P D u bp sm false)
       (actual_amplitudes P D u bp sm true) (by norm_num[amp,ea])
   rw[abs_mul,unit_pole,one_mul] at a
   have b0:=abs_of_relative (D.base c j)
   change |basicField c j D.massSol D.defectSol+((actualNL P c j).re+(body c j u).re)+p*A+q*B|≤_
   rw[show ∀x y z a b:ℝ,x+(y+z)+a+b=(x+y)+z+(a+b) by intros;ring]
   apply (abs_add_le ..).trans;apply (add_le_add_right (abs_add_le ..) _).trans
   apply (add_le_add_right (add_le_add_right (abs_add_le ..) _) _).trans
   unfold farBudgetQ
   simp only[Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat,re_qabs]
   dsimp only[p,q,A,B,C] at *
   linarith only[a,b0,bnd,out]
 apply accepted_far C j jl ju
 unfold coordOut;rw[if_neg (by simp [Nat.ne_of_gt orientNear]),abs_mul,direction_abs,one_mul]
 exact v
#print axioms far_inward
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

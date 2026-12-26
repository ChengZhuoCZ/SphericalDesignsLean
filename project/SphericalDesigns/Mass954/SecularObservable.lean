import SphericalDesigns.Mass954.FieldDefs
import SphericalDesigns.Mass954.MirrorPoles
import SphericalDesigns.Box954.ActualAngles954
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex Finset SphericalDesigns.Grid Kernel
noncomputable section
set_option maxHeartbeats 600000
set_option maxRecDepth 32768
/-- Exact preliminary row at the actual physical ring angle. The secular
meridional field contributes a sine term with a MINUS sign, and zero
secondary field. The reference latitude measure is not a grid sum. -/
lemma secular_local(t u A X:ℝ):
 (Complex.exp (I*(t:ℂ))*((A:ℂ)*(Real.cos (u/2):ℂ)+
    I*(u:ℂ)*linFrequency (1/2) u (X:ℂ) 0)).re=
 Real.cos (u/2)*(A*Real.cos t-u*X*Real.sin t):=by
 have er:(Complex.exp (I*(t:ℂ))).re=Real.cos t:=by rw[Complex.exp_re];simp[Complex.mul_re,Complex.mul_im]
 have ei:(Complex.exp (I*(t:ℂ))).im=Real.sin t:=by rw[Complex.exp_im];simp[Complex.mul_re,Complex.mul_im]
 simp only[linFrequency,mul_zero,add_zero,show (1/2:ℝ)*u=u/2 by ring,
   Complex.mul_re,Complex.mul_im,Complex.add_re,Complex.add_im,er,ei,Complex.I_re,Complex.I_im,
   Complex.ofReal_im,Complex.ofReal_re,zero_mul,mul_zero,sub_zero,add_zero,one_mul,zero_add]
 ring
lemma chart_sample(j:Fin 504):BoxCert.chartBase j=954*sampleθ 504 j.val:=by
 unfold BoxCert.chartBase sampleθ pitch;norm_num;ring
lemma sec_source(j:Fin 504):
 secField true j=X0*Real.cos (sampleθ 504 j.val) ∧ secField false j=0:=by
 refine ⟨?_,rfl⟩
 change X0*Real.cos ((4*(j.val:ℝ)+3)*α)=_
 rw[show (4*(j.val:ℝ)+3)*α=sampleθ 504 j.val by unfold α sampleθ pitch;norm_num;ring]
theorem sampled_preliminary(k:ℤ):
 let u:ℝ:=(k:ℝ)/954
 (∑j:Fin 504,Complex.exp (I*((u*BoxCert.chartBase j:ℝ):ℂ))*
    ((ideal j.val:ℂ)*(Real.cos (u/2):ℂ)+I*(u:ℂ)*linFrequency (1/2) u
    ((secField true j:ℝ):ℂ) ((secField false j:ℝ):ℂ))).re=preliminary954 k:=by
 let u:ℝ:=(k:ℝ)/954
 dsimp only
 rw[Complex.re_sum]
 have atSite(j:Fin 504):((k:ℝ)/954)*BoxCert.chartBase j=(k:ℝ)*sampleθ 504 j.val:=by rw[chart_sample];ring
 simp_rw[atSite,fun j=> (sec_source j).2,Complex.ofReal_zero,secular_local,nominal_weight,fun j=> (sec_source j).1]
 unfold preliminary954 preliminary
 rw[←Finset.mul_sum]
 apply congrArg (fun z:ℝ=>Real.cos (((k:ℝ)/954)/2)*z)
 let f:ℕ→ℝ:=fun j=> C0*Real.sin (sampleθ 504 j)*Real.cos ((k:ℝ)*sampleθ 504 j)-
   ((k:ℝ)/954)*X0*Real.cos (sampleθ 504 j)*Real.sin ((k:ℝ)*sampleθ 504 j)
 change _=∑j∈range 504,f j
 rw[←Fin.sum_univ_eq_sum_range f]
 apply sum_congr rfl;intro j _;unfold f;ring
#print axioms sampled_preliminary
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

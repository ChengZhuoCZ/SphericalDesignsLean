import SphericalDesigns.PolarRemovable
namespace SphericalDesigns.Construction.PolarSinc
open Complex Metric Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 1900000
lemma disk_steps {H e:ℝ}(hp:0≤H)(hu:H≤149/100)(ep:0≤e)(eu:e≤1/950)
 (z:ℂ)(hz:‖z‖<181/100):
 ‖(H:ℂ)*(z+e)‖<27/10 ∧ ‖(H:ℂ)*(z-e)‖<27/10:=by
 have a:=norm_add_le z (e:ℂ);have b:=norm_sub_le z (e:ℂ)
 simp only[Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg ep] at a b
 simp only[norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hp]
 constructor
 · exact (mul_le_mul hu (a.trans (add_le_add hz.le eu)) (norm_nonneg _) (by norm_num)).trans_lt (by norm_num)
 · exact (mul_le_mul hu (b.trans (add_le_add hz.le eu)) (norm_nonneg _) (by norm_num)).trans_lt (by norm_num)
theorem de_holomorphic {H e:ℝ}(hp:0≤H)(hu:H≤149/100)(ep:0≤e)(eu:e≤1/950)(X:ℂ):
 DifferentiableOn ℂ (dExt H e X) (ball 0 (181/100)):=by
 intro z hz;have h:=disk_steps hp hu ep eu z (by simpa using hz)
 have fp:DifferentiableAt ℂ (fun z:ℂ=>(H:ℂ)*(z+e)) z:=by fun_prop
 have fm:DifferentiableAt ℂ (fun z:ℂ=>(H:ℂ)*(z-e)) z:=by fun_prop
 have pp:=phiC_diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr h.1))
 have pm:=phiC_diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr h.2))
 have rp:=recC_diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr (h.1.trans (by norm_num))))
 have rm:=recC_diff.differentiableAt (isOpen_ball.mem_nhds (mem_ball_zero_iff.mpr (h.2.trans (by norm_num))))
 have ph1:=pp.comp z fp;have ph2:=pm.comp z fm;have r1:=rp.comp z fp;have r2:=rm.comp z fm
 have g:DifferentiableAt ℂ (fun u:ℂ=>H*(phiC ((H:ℂ)*(u+e))-phiC ((H:ℂ)*(u-e)))/(4*(e:ℂ)*Complex.cos ((e:ℂ)/2))) z:=
   ((ph1.sub ph2).const_mul (H:ℂ)).div_const _
 have j:DifferentiableAt ℂ (fun u:ℂ=>X*((sincC ((H:ℂ)*(u+e)))⁻¹+(sincC ((H:ℂ)*(u-e)))⁻¹)/(8*(H:ℂ))) z:=
   ((r1.add r2).const_mul _).div_const _
 have t0:DifferentiableAt ℂ (fun u:ℂ=>(u+e)/4) z:=by fun_prop
 have t1:DifferentiableAt ℂ (fun u:ℂ=>(u-e)/4) z:=by fun_prop
 have A:DifferentiableAt ℂ (aExt e) z:=((sincC_entire.differentiableAt.comp z t0).mul
          (sincC_entire.differentiableAt.comp z t1)).div_const _
 exact (A.add ((show DifferentiableAt ℂ (fun u:ℂ=>Complex.cos (u/2)) z by fun_prop).mul (g.sub j))).differentiableWithinAt
def quotient(H e X:ℂ):ℂ→ℂ:=dslope (dExt H e X) 0
theorem quotient_holo{H e:ℝ}(hp:0≤H)(hu:H≤149/100)(ep:0≤e)(eu:e≤1/950)(X:ℂ):
 DifferentiableOn ℂ (quotient H e X) (ball 0 (181/100)):=
 (Complex.differentiableOn_dslope (ball_mem_nhds _ (by norm_num))).mpr (de_holomorphic hp hu ep eu X)
lemma quotient_away{H e X z:ℂ}(hz:z≠0)(d0:dExt H e X 0=0):
 quotient H e X z=dExt H e X z/z:=by rw[quotient,dslope_of_ne _ hz];simp[slope,d0,div_eq_inv_mul]
#print axioms quotient_holo
end
end SphericalDesigns.Construction.PolarSinc

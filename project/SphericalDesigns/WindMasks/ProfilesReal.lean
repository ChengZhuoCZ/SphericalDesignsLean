import SphericalDesigns.WindMasks.Binding
namespace SphericalDesigns.Mask.Coefficients
noncomputable section
set_option maxHeartbeats 1800000
def rawU(x:ℝ):ℝ:=x*((Mone x)^2+(Mtwo x)^2)
def rawW(x:ℝ):ℝ:=x*((29/100*(Qone x))^2+(118/100*(Qtwo x))^2)
def rawZ(x:ℝ):ℝ:=x^3*((Mone' x)^2+(Mtwo' x)^2)/310^2
lemma exactU(x:ℝ):eval x u=(den:ℝ)^2*rawU x:=by
 simp only[u,squares,eval_add,eval_mul,eval,Int.cast_zero,zero_add,rawU,Mone,Mtwo]
 field_simp [den_pos.ne'] <;>ring
lemma exactW(x:ℝ):eval x w=10000*(den:ℝ)^2*rawW x:=by
 simp only[w,squares,eval,eval_add,eval_mul,eval_scale,Int.cast_ofNat,Int.cast_zero,zero_add,rawW,Qone,Qtwo]
 field_simp [den_pos.ne'] <;>ring
lemma exactZ(x:ℝ):eval x z=310^2*(den:ℝ)^2*rawZ x:=by
 simp only[z,squares,eval,eval_add,eval_mul,Int.cast_zero,zero_add,rawZ,Mone',Mtwo']
 field_simp [den_pos.ne'] <;>ring
lemma exactB(x:ℝ):eval x bb=(den:ℝ)^2*(Bwin x)^2:=by
 simp only[bb,eval_mul,Bwin];field_simp[den_pos.ne'] <;>ring
lemma constE(n:ℤ)(x:ℝ):eval x (con n)=n*(den:ℝ)^2:=by
 simp[con,eval]
end
end SphericalDesigns.Mask.Coefficients

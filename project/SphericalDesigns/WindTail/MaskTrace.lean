import SphericalDesigns.WindTail.WindowBounds
import SphericalDesigns.WindTail.ChooseZ
import SphericalDesigns.WindTail.ExteriorRate
namespace SphericalDesigns.Mask.Tail
open Real Coefficients
noncomputable section
set_option maxHeartbeats 1000000
def traceAt(x:ℝ):ℝ:=let s:=|x|;s*((Mone x)^2+(Mtwo x)^2)+
 ((29/100*Mone x)^2+(118/100*Mtwo x)^2)/s+s^3*((Mone' x)^2+(Mtwo' x)^2)/310^2
private lemma sqcap {a t:ℝ}(h: |a|≤t): a^2≤t^2:=by have z:=abs_le.mp h;exact sq_le_sq' z.1 z.2
lemma trace_bounds(x v d:ℝ)(spos:0 < |x|)(one: |Mone x|≤v)(two: |Mtwo x|≤v)
 (d1: |Mone' x|≤d)(d2: |Mtwo' x|≤d):
 traceAt x≤ |x| *(2*v^2)+((29/100:ℝ)^2+(118/100)^2)*v^2/ |x| + |x|^3*(2*d^2)/310^2:=by
 have a:=sqcap one
 have b:=sqcap two
 have c:=sqcap d1
 have e:=sqcap d2
 have A:=mul_le_mul_of_nonneg_left (add_le_add a b) spos.le
 have B:=div_le_div_of_nonneg_right (add_le_add (mul_le_mul_of_nonneg_left a (sq_nonneg (29/100:ℝ))) (mul_le_mul_of_nonneg_left b (sq_nonneg (118/100:ℝ)))) spos.le
 have C:=div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left (add_le_add c e) (pow_nonneg spos.le 3)) (sq_nonneg (310:ℝ))
 convert add_le_add (add_le_add A B) C using 1 <;> dsimp [traceAt] <;> ring
theorem trace_near {x:ℝ}(low:287/250≤ |x|)(hi: |x|≤6/5):traceAt x≤90:=by
 obtain ⟨a,b,_,d,e⟩:=windows_near hi
 have H:=trace_bounds x 4 750 (by linarith only[low]) a b d e
 have I:1/ |x|≤1:=by rw[div_le_iff₀ (show 0 < |x| by linarith only[low])];linarith only[low]
 have C:=pow_le_pow_left₀ (abs_nonneg x) hi 3
 simp only[div_eq_mul_inv,one_mul] at H I C hi
 linarith only[H,I,C,hi]
theorem trace_outer {x:ℝ}(low:6/5≤ |x|):traceAt x≤400000*(growth x)^303:=by
 obtain ⟨z1,xz,ts,_⟩:=growth_props x
 let z:=growth x
 have zz:1≤z:=z1
 have zz0:=zero_le_one.trans zz
 obtain ⟨a,b,_,d,e⟩:=windows_z z1 xz ts
 have H:=trace_bounds x (4*z^150) (56250*z^150) (by linarith only[low]) a b d e
 have sx: |x|≤(8/5)*z:=by rw[abs_div,abs_mul,abs_of_pos (by norm_num:0<(5:ℝ)),abs_of_pos (by norm_num:0<(8:ℝ))] at xz;dsimp[z];linarith only[xz]
 have si:1/ |x|≤1:=by rw[div_le_iff₀ (show 0 < |x| by linarith only[low])];linarith only[low]
 let p:=z^300
 have p0:0≤p:=pow_nonneg zz0 300
 have A:=mul_le_mul_of_nonneg_right sx p0
 have B:=mul_le_mul_of_nonneg_right si p0
 have C:=mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg x) sx 3) p0
 have z2:z^301≤z^303:=pow_le_pow_right₀ zz (by decide)
 have z3:z^300≤z^303:=pow_le_pow_right₀ zz (by decide)
 have s150:(z^150)^2=z^300:=by rw[←pow_mul]
 have zf:z*z^300=z^301:=by rw[←pow_succ']
 have zc:z^3*z^300=z^303:=by rw[←pow_add]
 dsimp[p] at A B C
 simp only[mul_pow,s150] at H C
 change traceAt x≤400000*z^303
 rw[←zf] at z2
 rw[←zc]
 have z4:z^300≤z^3*z^300:=by rwa[zc]
 have z5:z*z^300≤z^3*z^300:=by rwa[zc]
 simp only[div_eq_mul_inv,one_mul] at H A B C
 linarith only[H,A,B,C,z4,z5,mul_nonneg (pow_nonneg zz0 3) p0]
#print axioms trace_outer
end
end SphericalDesigns.Mask.Tail

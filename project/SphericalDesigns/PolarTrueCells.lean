import SphericalDesigns.PolarDefectGrid
import SphericalDesigns.LatitudeDirectMassCheck
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1200000
set_option exponentiation.threshold 1024
def certified(x:Expr)(n:ℤ):Bool:=x.check && checksAround x.box n
lemma true_cell {x:Expr}{n:ℤ}(h:certified x n):|x.val-(n:ℝ)/10^12|≤1/10^12:=by
 obtain ⟨a,b⟩:=Bool.and_eq_true_iff.mp h
 exact around_re (Expr.sound _ a) b
def witness (L M x:ℚ)(p:ℤ×ℤ):Bool:=
 certified (gRe L M x) p.1 && certified (gIm L M x) p.2
theorem source_cell{L M:ℚ}(hl:L≠0)(hm:M≠0)(x:ℚ)(p:ℤ×ℤ)(h:witness L M x p):
 ‖gRaw L ((M/L:ℚ):ℝ) x-number p‖≤2/10^12:=by
 obtain ⟨a,b⟩:=Bool.and_eq_true_iff.mp h
 have u:=true_cell a;have v:=true_cell b
 obtain ⟨A,B⟩:=g_components hl hm x
 rw[A] at u;rw[B] at v
 have z:=Complex.norm_le_abs_re_add_abs_im (gRaw L ((M/L:ℚ):ℝ) x-number p)
 change _≤|(gRaw L ((M/L:ℚ):ℝ) x).re-(p.1:ℝ)/10^12| + |(gRaw L ((M/L:ℚ):ℝ) x).im-(p.2:ℝ)/10^12| at z
 linarith only[u,v,z]
theorem xs954:|xStar 954 (winH 954 1009) (1/954)-1463261421268/10^12|≤1/10^12:=by
 have z:=true_cell (x:=xE 954 1009) (n:=1463261421268) (by decide +kernel)
 rw[xs_eq (by decide: (954:ℚ)≠0) (by decide:(1009:ℚ)≠0)] at z
 norm_num at z ⊢;exact z
theorem near_pole_954:‖gRaw 954 ((1009/954:ℚ):ℝ) ((1/1024:ℚ):ℝ)-number (275040,59765731)‖≤2/10^12:=by
 simpa only[Rat.cast_ofNat] using source_cell (L:=954) (M:=1009) (by decide) (by decide) (1/1024) (275040,59765731) (by decide +kernel)
#print axioms near_pole_954
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid

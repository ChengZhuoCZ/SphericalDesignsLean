import SpinShell.Finite
import SphericalDesigns.GramCertificate
open scoped BigOperators
namespace SphereCert.SpinShell
noncomputable section
def spreadMat {N:ℕ} (b:Fin (N+1)→Band)(k:Fin (N+1))(i:Fin (N+3)):ℝ:=spread k (b k) i
def advance {N:ℕ}(b:Fin (N+1)→Band)(x:Fin (N+1)→ℝ)(i:Fin (N+3)):ℝ:=
 (∑ k,spreadMat b k i * x k)/((N:ℝ)+2)
theorem joint_form {N:ℕ}(c s:ℝ)(circle:c^2+s^2=1)(x:Fin (N+1)→ℝ):
 (∑ i,(∑ k,spreadMat (Tcol c s) k i*x k)^2)+(∑ i,(∑ k,spreadMat (Wcol c s) k i*x k)^2)=
 ((N:ℝ)+2)^2*(∑ k,(x k)^2):=by
 classical
 rw[← SphericalDesigns.GramCertificate.form_gram,← SphericalDesigns.GramCertificate.form_gram]
 unfold SphericalDesigns.GramCertificate.form
 rw[← Finset.sum_add_distrib]
 simp_rw[← Finset.sum_add_distrib]
 simp_rw[← add_mul]
 change (∑ i,∑ j,gram c s i j*x i*x j)=_
 simp_rw[gram_complete _ _ circle]
 rw[Finset.mul_sum]
 apply Finset.sum_congr rfl
 intro i _
 simp[ite_mul,sq,mul_assoc]
theorem isometric_pair {N:ℕ}(c s:ℝ)(circle:c^2+s^2=1)(x:Fin (N+1)→ℝ):
 (∑ i,(advance (Tcol c s) x i)^2)+(∑ i,(advance (Wcol c s) x i)^2)=∑ k,(x k)^2:=by
 unfold advance
 simp_rw[div_pow]
 rw[← Finset.sum_div,← Finset.sum_div,← add_div,joint_form _ _ circle]
 have h:((N:ℝ)+2)^2≠0:=by positivity
 field_simp
theorem degree_contract {N:ℕ}(c s:ℝ)(circle:c^2+s^2=1)(x:Fin (N+1)→ℝ):
 (∑ i,(advance (Tcol c s) x i)^2)≤∑ k,(x k)^2:=by
 have h:=isometric_pair c s circle x
 linarith only [h,Finset.sum_nonneg (s:=Finset.univ) (fun i (_:i∈Finset.univ)=>sq_nonneg (advance (Wcol c s) x i))]
theorem derivative_contract {N:ℕ}(c s:ℝ)(circle:c^2+s^2=1)(x:Fin (N+1)→ℝ):
 (∑ i,(advance (Tcol (-s) c) x i)^2)≤∑ k,(x k)^2:=
 degree_contract _ _ (by nlinarith only[circle]) x
#print axioms isometric_pair
#print axioms degree_contract
#print axioms derivative_contract
end
end SphereCert.SpinShell

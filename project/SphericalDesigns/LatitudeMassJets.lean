import SphericalDesigns.LatitudeMassPolynomial
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 440000
def moment64(y:ℝ)(k:ℤ)(v:ℝ):ℂ:=∑j∈range 64,tauWeight j*gradChar j y k v
def innerP(s:Bool)(a y w:ℝ)(k:ℤ):ℂ:=
 let p:=(quarter s).1/2*W (a/2) (y-w)
 let q:=(quarter s).2/2*W (-(a/2)) (y-w)
 p*moment64 y k a+(p+q)*moment64 y k 0+q*moment64 y k (-a)
lemma inner_formula(s:Bool)(a y w:ℝ)(k:ℤ):innerP s a y w k=linear4 (four s a)
 (avgWP 64 (a/2) (a/2) y w k) (avgWP 64 (a/2) (-(a/2)) y w k)
 (avgWP 64 (-(a/2)) (a/2) y w k) (avgWP 64 (-(a/2)) (-(a/2)) y w k):=by
 unfold innerP linear4 four avgWP moment64
 rw[show a/2+a/2=a by ring,show -(a/2)+-(a/2) = -a by ring,neg_add_cancel,add_neg_cancel];ring
lemma innerP_error(s:Bool)(a y w:ℝ)(k:ℤ)(hy:y=0 ∨ y=1):‖innerChar s a y w k-innerP s a y w k‖≤1/10^24:=by
 set u:ℝ:=a/2
 let D:=fun v z:ℝ=>avgW v z y w k-avgWP 64 v z y w k
 have R:innerChar s a y w k-innerP s a y w k=
  (quarter s).1/2*D u u+((quarter s).2/2*D u (-u)+((quarter s).1/2*D (-u) u+(quarter s).2/2*D (-u) (-u))):=by
  unfold innerChar;rw[inner_formula];unfold linear4 four D;dsimp;ring
 have p:‖(quarter s).1/2‖=(1/4:ℝ):=by cases s <;> norm_num[quarter,norm_div,norm_neg]
 have q:‖(quarter s).2/2‖=(1/4:ℝ):=by cases s <;> norm_num[quarter,norm_div,norm_neg]
 have b(v z:ℝ):‖D v z‖≤1/10^24:=avgWP_error v z y w k hy
 rw[R];apply (norm_add_le ..).trans;apply le_trans (add_le_add_left (norm_add_le ..) _)
 apply le_trans (add_le_add_left (add_le_add_left (norm_add_le ..) _) _)
 simp only[norm_mul,p,q];linarith only[b u u,b u (-u),b (-u) u,b (-u) (-u)]
def massP(s:Bool)(a h:ℝ)(k:ℤ):ℂ:=((h:ℂ)*basePref s/(Real.sin (a/2):ℂ))*(innerP s a 1 0 k-innerP s a 0 1 k)
/-- Direct source approximation, no table of mass constants assumed. Each pole
shift needs the same 64 jets at just 0,+a,−a; both signs are explicit. -/
theorem true_massP(s:Bool){a:ℝ}(pa:0<a)(sa:1/2<Real.sin (a/2))(h:ℝ)(k:ℤ):
 ‖Operator.physCoeff (fun x=>component s (pairAt a x (massSource a h))) k-massP s a h k‖≤4*|h|/10^24:=by
 have pr:‖basePref s‖≤1:=by cases s <;> norm_num[basePref,norm_div]
 have sc:‖(h:ℂ)*basePref s/(Real.sin (a/2):ℂ)‖≤2*|h|:=by
  rw[norm_div,norm_mul,Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos (by linarith : 0<Real.sin (a/2))]
  apply (div_le_iff₀ (by linarith)).mpr
  calc _ ≤ |h| * 1:=mul_le_mul_of_nonneg_left pr (abs_nonneg _)
       _ ≤ _:=by nlinarith only[mul_le_mul_of_nonneg_left (le_of_lt sa) (abs_nonneg h)]
 rw[mass_fourier s pa h k,massP,←mul_sub,norm_mul]
 rw[show innerChar s a 1 0 k-innerChar s a 0 1 k-(innerP s a 1 0 k-innerP s a 0 1 k)=
    (innerChar s a 1 0 k-innerP s a 1 0 k)-(innerChar s a 0 1 k-innerP s a 0 1 k) by abel]
 have H:‖(innerChar s a 1 0 k-innerP s a 1 0 k)-(innerChar s a 0 1 k-innerP s a 0 1 k)‖≤2/10^24:=
  (norm_sub_le ..).trans ((add_le_add (innerP_error s a 1 0 k (Or.inr rfl)) (innerP_error s a 0 1 k (Or.inl rfl))).trans (by norm_num))
 exact (mul_le_mul sc H (norm_nonneg _) (by positivity)).trans_eq (by ring)
#print axioms true_massP
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic

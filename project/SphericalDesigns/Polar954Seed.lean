import SphericalDesigns.PolarRawFast
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
open Real Complex SphereCert.Support BoxFFT
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 1200000
set_option exponentiation.threshold 1024
def span(n:ℤ):ZBox:=⟨Q300*(n-1)/10^60,-(-(Q300*(n+1))/10^60)⟩
def p:Box:=⟨span (999998788210072703622821076025753771459836497932303262912451),span (1556784630627475863663663425184191032059087587780581820682)⟩
theorem p_true:Holds Q300 p (thetaPhase (π*((1/(2*1009):ℚ):ℝ))):=widen (a:=wholePi (1/(2*1009))) (b:=p) (by decide +kernel) (wholePi_valid (1/(2*1009)) (by norm_num))
def z:Box:=⟨span (999998823451701909929025710171526019048267922889765039223863),span (1533980186284765612303697150264079079954864575237392967615)⟩
theorem z_true:Holds Q300 z (thetaPhase (π*((1/2048:ℚ):ℝ))):=widen (a:=wholePi (1/2048)) (b:=z) (by decide +kernel) (wholePi_valid (1/2048) (by norm_num))
def d:Box:=⟨span (999999866649185359007344551633216021506115200987697752885497),span (516431613574871639538723407911293246510887441018892996965)⟩
theorem d_true:Holds Q300 d (thetaPhase (((1009/954/2048:ℚ):ℝ))):=widen (a:=phase300 (1009/954/2048)) (b:=d) (by decide +kernel) (rationalPhase_ok (1009/954/2048) (by norm_num))
def cp:ZBox:=span (2833709201776311646268237403749870410666977118081024008624365721)
theorem cp_true:cp.Holds Q300 (cPrime 954 (winH 954 1009) (1/954)):=by
 let b:=(cpE 954 1009).box
 have h:narrow b cp:=by decide +kernel
 have v:=Expr.sound (cpE 954 1009) (by decide +kernel)
 rw[cp_eq (by decide:(954:ℚ)≠0) (by decide:(1009:ℚ)≠0)] at v
 exact ⟨(Int.cast_le.mpr h.1).trans v.1,v.2.trans (Int.cast_le.mpr h.2)⟩
def xs:ZBox:=span (1463261421268324351619581646312396830391196661655201716152436)
theorem xs_true:xs.Holds Q300 (xStar 954 (winH 954 1009) (1/954)):=by
 let b:=(xE 954 1009).box
 have h:narrow b xs:=by decide +kernel
 have v:=Expr.sound (xE 954 1009) (by decide +kernel)
 rw[xs_eq (by decide:(954:ℚ)≠0) (by decide:(1009:ℚ)≠0)] at v
 exact ⟨(Int.cast_le.mpr h.1).trans v.1,v.2.trans (Int.cast_le.mpr h.2)⟩

def zPow(j:ℕ):Box:=rapidPow 11 z j
def dPow(j:ℕ):Box:=rapidPow 11 d j
def x(j:ℕ):ℚ:=(j:ℚ)/1024
lemma zPow_true(j:ℕ)(jh:j<2048):Holds Q300 (zPow j) (thetaPhase (π*(x j:ℝ)/2)):=by
 have p:=rapidPow_ok z_true 11 j jh;rw[phase_nat] at p
 convert p using 1;congr 1;unfold x;push_cast;ring
lemma dPow_true(j:ℕ)(jh:j<2048):Holds Q300 (dPow j) (thetaPhase (((1009/954*x j/2:ℚ):ℝ))):=by
 have p:=rapidPow_ok d_true 11 j jh;rw[phase_nat] at p
 convert p using 1;congr 1;unfold x;push_cast;ring
def rawOut(j:ℕ):Box:=out 954 1009 (x j) p (zPow j) (dPow j) cp xs
def valid(j:ℕ)(v:ℤ×ℤ):Bool:=
 let q:=spair p (zPow j);strict q.1 && strict q.2 && bothAround (rawOut j) v
theorem candidate (j:ℕ)(jh:j<2048)(v:ℤ×ℤ)(h:valid j v):
 ‖gRaw 954 ((1009/954:ℚ):ℝ) (x j)-number v‖≤2/10^12:=by
 simp only[valid,Bool.and_eq_true,bothAround] at h
 have a:=output_ok 954 1009 (x j) (by decide) (by decide) p_true (zPow_true j jh) (dPow_true j jh) cp_true xs_true h.1.1 h.1.2
 have u:=around_re a.1 h.2.1;have w:=around_re a.2 h.2.2
 have z:=Complex.norm_le_abs_re_add_abs_im (gRaw 954 ((1009/954:ℚ):ℝ) (x j)-number v)
 change _≤|(gRaw 954 ((1009/954:ℚ):ℝ) (x j)).re-(v.1:ℝ)/10^12| + |(gRaw 954 ((1009/954:ℚ):ℝ) (x j)).im-(v.2:ℝ)/10^12| at z
 linarith only[u,w,z]
#print axioms candidate
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954

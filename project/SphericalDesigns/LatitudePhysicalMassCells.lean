import SphericalDesigns.LatitudePhysicalMix
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
noncomputable section
set_option maxHeartbeats 900000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1024
def rawH(i:Fin 50):ZBox:=mulOut Q300 piWide (ratCell Q300 (2/qratio i))
lemma rawH_ok(i:Fin 50):(rawH i).Holds Q300 (Transition.Geom.spacing i):=by
 have h:=mulOut_sound (by decide:0<(Q300:ℤ)) piWide_ok (ratCell_sound Q300 (2/qratio i))
 convert h using 1
 unfold Transition.Geom.spacing qratio;push_cast
 have d:(Transition.Mass.period i:ℝ)≠0:=by unfold Transition.Mass.period;positivity
 have e:(Transition.Mass.frequency (Transition.Mass.period i):ℝ)≠0:=by unfold Transition.Mass.frequency;positivity
 field_simp <;> ring
def half(i:Fin 50):Box:=phase300 (qratio i/2)
lemma half_ok(i:Fin 50):Holds Q300 (half i) (W (Operator.realRatio i/2) 1):=by
 have a:=Operator.true_parameters i
 have u:|(qratio i:ℝ)/2|≤2:=by rw[qratio_real,abs_of_pos (by linarith only[a.1])];linarith only[a.2.1]
 simpa only[Rat.cast_div,Rat.cast_ofNat,qratio_real] using phase300_ok (qratio i/2) (by exact_mod_cast u)
def sinHalf(i:Fin 50):ZBox:=let b:=(half i).im;⟨max b.lo ((Q300:ℤ)/2),b.hi⟩
lemma sinHalf_ok(i:Fin 50):(sinHalf i).Holds Q300 (Real.sin (Operator.realRatio i/2)):=by
 have f:= (half_ok i).2
 have eq(s:ℝ):(W s 1).im=Real.sin s:=by unfold W;rw[Complex.ofReal_one,mul_one];exact Complex.exp_ofReal_mul_I_im s
 rw[eq] at f
 unfold sinHalf ZBox.Holds;dsimp only
 rw[Int.cast_max,max_le_iff];refine ⟨⟨f.1,?_⟩,f.2⟩
 have ss:1/2<Real.sin (Operator.realRatio i/2):=(Operator.true_parameters i).2.2.1
 have q:(((Q300:ℤ)/2:ℤ):ℝ)=((Q300:ℕ):ℝ)/2:=by norm_num[Q300]
 rw[q,Int.cast_natCast];linarith only[mul_le_mul_of_nonneg_left ss.le (show 0≤((Q300:ℕ):ℝ) by positivity)]
def scaleH(i:Fin 50):ZBox:=mulOut Q300 (rawH i) (invPosB Q300 (sinHalf i))
lemma scaleH_ok(i:Fin 50):(scaleH i).Holds Q300 (Transition.Geom.spacing i/Real.sin (Operator.realRatio i/2)):=by
 have p:0<(sinHalf i).lo:=lt_of_lt_of_le (by decide:0<(Q300:ℤ)/2) (le_max_right ..)
 simpa only[scaleH,div_eq_mul_inv,one_div,one_mul] using mulOut_sound (by decide:0<(Q300:ℤ)) (rawH_ok i) (invPosB_sound (by decide) p (sinHalf_ok i))
def total(s:Bool)(i:Fin 50)(plus z minus:Box):Box:=
 let w:=Numeric.scale Q300 (scaleH i) (applyMix s (half i) plus z minus)
 if s then w else Numeric.divided (Numeric.rot w) 2
theorem exact_finite(s:Bool)(i:Fin 50)(k:ℤ){p z m:Box}
 (ha:Holds Q300 p (averaged k (Operator.realRatio i)))(hz:Holds Q300 z (averaged k 0))(hm:Holds Q300 m (averaged k (-Operator.realRatio i))):
 let u:=((Transition.Geom.spacing i:ℝ):ℂ)*basePref s/(Real.sin (Operator.realRatio i/2):ℂ)*
  (triple s (Operator.realRatio i) k true-triple s (Operator.realRatio i) k false)
 Holds Q300 (total s i p z m) u:=by
 have hh:=Numeric.hscale (by decide:0<Q300) (scaleH_ok i) (mix_physical s _ k (half_ok i) ha hz hm)
 cases s
 · convert Numeric.hdiv (d:=2) (by decide) (Numeric.hrot hh) using 1
   simp only[basePref,Bool.false_eq_true,ite_false,ite_true,Complex.ofReal_div];ring
 · convert hh using 1;simp only[basePref,Bool.false_eq_true,ite_false,ite_true,Complex.ofReal_div];ring
theorem physical_box(s:Bool)(i:Fin 50)(k:ℤ){p z m:Box}
 (ha:Holds Q300 p (averaged k (Operator.realRatio i)))(hz:Holds Q300 z (averaged k 0))(hm:Holds Q300 m (averaged k (-Operator.realRatio i))):
 ∃u:ℂ,Holds Q300 (total s i p z m) u ∧ ‖Operator.physCoeff (BoxFFT.massActual s i) k-u‖≤24/10^24:=by
 let x:=Operator.true_parameters i
 refine ⟨_,exact_finite s i k ha hz hm,?_⟩
 apply (mass_three s x.1 x.2.2.1 (Transition.Geom.spacing i) k).trans
 rw[abs_of_nonneg x.2.2.2.2.1];linarith only[x.2.2.2.2.2]
#print axioms physical_box
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide

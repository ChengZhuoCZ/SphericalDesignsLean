import SphericalDesigns.LatitudeKernelL1
namespace SphericalDesigns.Construction.Latitude.Kernel
open Real Complex Set Finset MeasureTheory
noncomputable section
set_option maxHeartbeats 1300000
lemma geom_zero (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2)):
   totalL1 (pieces (atJet s n a) 0)≤ (Beta.ampli (n+1):ℝ):=by
  let f:=atJet s n a
  let A:=4*(114/100:ℝ)^n
  have hb {x:ℝ}(h:-(1/20)≤x)(g:x≤1+1/20):‖f 0 x‖≤A:=by simpa[A,f] using bound_all_jet (s:=s) (n:=n) a0 a1 dd h g 0
  have left:=integral_bound_const (A:=A) (a:= -(1/2)) (b:= -(1/20)) (by norm_num) (cont_jet (shift_chain (at_chain s n a)) 0)
     (fun x hx=>hb (by linarith[hx.1]:-(1/20)≤x+1) (by linarith[hx.2]))
  have right:=integral_bound_const (A:=A) (a:=1/20) (b:=1/2) (by norm_num) (cont_jet (at_chain s n a) 0)
     (fun x hx=>hb (by linarith[hx.1]) (by linarith[hx.2]))
  have mid:=integral_bound_const (A:=A) (a:= -(1/20)) (b:=1/20) (by norm_num) (cont_jet (middle_chain (at_chain s n a)) 0)
    (fun x hx=>by rw[middleJ,zero_prod];exact blend_norm (w_range hx) (hb hx.1 (by linarith[hx.2])) (hb (by linarith[hx.1]:-(1/20)≤x+1) (by linarith[hx.2])))
  have B:(Beta.ampli (n+1):ℝ)=A:=by unfold Beta.ampli A;push_cast;norm_num
  rw[B];change (∫x in (-(1/2):ℝ)..(-(1/20)),‖shiftJ f 0 x‖)+(∫x in (-(1/20):ℝ)..1/20,‖middleJ f 0 x‖)+
    (∫x in (1/20:ℝ)..1/2,‖f 0 x‖)≤_
  linarith only[left,mid,right]
/-- Uniform coefficient and sharp order-twelve decay of EACH of the two real manuscript
components, for all monomial orders. The Fourier integral is over the actual smooth
two-alias multiplier, not an unconstrained sequence obeying a decay hypothesis. -/
theorem physical_bounds (s:Bool)(n:ℕ){a:ℝ}(a0:0≤a)(a1:a≤106/100)(dd:1/2<Real.sin (a/2))(l:ℤ):
   ‖actualCoefficient s n a l‖≤(Beta.ampli (n+1):ℝ) ∧
   (l≠0→‖actualCoefficient s n a l‖≤(Beta.Mhat (n+1):ℝ)/|(l:ℝ)|^12):=by
  let f:=pieces (atJet s n a)
  have c(j:ℕ)(i:Fin 3):Continuous (f j i):=cont_jet (pieces_chain (at_chain s n a) i) j
  rw[source_piece_coefficient];constructor
  · apply le_trans _ (geom_zero s n a0 a1 dd);unfold totalL1 combined
    apply (norm_add_le ..).trans;apply add_le_add _ (segment_norm l (by norm_num) _ (c 0 2))
    exact (norm_add_le ..).trans (add_le_add (segment_norm l (by norm_num) _ (c 0 0)) (segment_norm l (by norm_num) _ (c 0 1)))
  · intro nz
    have g:=full_bound 12 nz f (fun j _=>c j) (fun j _ i x _=>pieces_chain (at_chain s n a) i j x)
       (fun j h=>pieces_period (atJet s n a) j h)
    have ll:0 < |(l:ℝ)|:=abs_pos.mpr (by exact_mod_cast nz)
    have p:314/100≤Real.pi:=by linarith[Real.pi_gt_d4]
    have num:=geom_norm s n a0 a1 dd
    have pn:0≤(Beta.ampli (n+1):ℝ)*(Beta.shapePoly (n+1):ℝ):=by
      apply le_trans _ num
      unfold totalL1
      exact add_nonneg (add_nonneg (intervalIntegral.integral_nonneg (by norm_num) (fun _ _=>norm_nonneg _)) (intervalIntegral.integral_nonneg (by norm_num) (fun _ _=>norm_nonneg _))) (intervalIntegral.integral_nonneg (by norm_num) (fun _ _=>norm_nonneg _))
    apply g.trans
    rw[mul_pow];unfold Beta.Mhat;push_cast
    rw[div_div];apply div_le_div₀ pn num (by positivity)
    apply mul_le_mul_of_nonneg_right _ (by positivity);exact pow_le_pow_left₀ (by norm_num) (by linarith only[p]) _
end
end SphericalDesigns.Construction.Latitude.Kernel

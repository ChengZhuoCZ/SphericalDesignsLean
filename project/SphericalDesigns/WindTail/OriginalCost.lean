import SphericalDesigns.WindTail.FilteredBands
import SphericalDesigns.WindTail.PhysicalTail
namespace SphericalDesigns.Mask.Tail
open Real Finset Sample Coefficients SphericalDesigns.Polar
noncomputable section
set_option maxHeartbeats 1400000
lemma psi_weighted (m k L:ℕ)(w:Fin (k+1)→ℂ)(y:ℝ):
 nativePsi m k L w y=weightedWave w (fun i=>radialCol m i (y/L)):=by
 apply Complex.ext
 · exact (weighted_parts ..).1.symm
 · exact (weighted_parts ..).2.symm
lemma physical_jet {m k L:ℕ}(w:Fin (k+1)→ℂ)(y:ℝ):
 HasDerivAt (nativePsi (m+1) k L w) (nativeV (m:=m) L (y/L) w) y:=by
 have h:=HasDerivAt.fun_sum (u:=univ) (fun (i:Fin (k+1)) _=>
   ((radialDiff (m+1) i.val (y/L)).hasDerivAt.comp y ((hasDerivAt_id y).div_const (L:ℝ))).ofReal_comp.const_mul (w i))
 convert h using 1
 · funext z;rw[psi_weighted];rfl
 · simp only[nativeV,weightedWave,Complex.real_smul,Complex.ofReal_mul,Complex.ofReal_div,Complex.ofReal_one,Complex.ofReal_natCast,mul_sum]
   apply sum_congr rfl;intros;unfold northCol;ring
lemma physical_east {m k L:ℕ}(w:Fin (k+1)→ℂ)(y:ℝ):
 ((xScale (m+1) L y:ℝ):ℂ)*nativePsi (m+1) k L w y=nativeH (m:=m) L (y/L) w:=by
 rw[psi_weighted]
 simp only[xScale,wScale,nativeH,weightedWave,eastCol,Complex.real_smul,Complex.ofReal_mul,Complex.ofReal_div,
 Complex.ofReal_one,Complex.ofReal_add,Complex.ofReal_natCast,Nat.cast_add,Nat.cast_one,mul_sum]
 apply sum_congr rfl;intros;ring
def qselect (b:Bool):ℝ→ℝ:=if b then Qtwo else Qone
def dselect (b:Bool):ℝ→ℝ:=if b then Mtwo' else Mone'
lemma derivative_sel(b:Bool)(x:ℝ):HasDerivAt (filtSel b) (dselect b x) x:=by
 cases b;exact derivative_one _;exact derivative_two _
lemma quotient_sel(b:Bool)(x:ℝ):filtSel b x=x*qselect b x:=by
 cases b;exact (quotients x).1;exact (quotients x).2
lemma trueG_jet {m L y:ℝ}{f:ℝ→ℂ}{v:ℂ}(b:Bool)(ln:L≠0)(mp:m≠0)(wn:wScale L y≠0)(hf:HasDerivAt f v y):
 let x:=xScale m L y;let H:ℂ:=(x:ℂ)*f y
 originalCG b false m L f y=(sqrt m) • (filtSel b x • v-(cos (y/L)*x*dselect b x/m) • H) ∧
 originalCG b true m L f y=(sqrt m) • ((rate b*qselect b x) • H):=by
 dsimp only
 let x:=xScale m L y
 have der:=((derivative_sel b x).comp y (x_jet ln y wn mp)).ofReal_comp
 have D:=((der.const_mul (sqrt m:ℂ)).mul hf).deriv
 change deriv (fun z=>(sqrt m:ℂ)*((filtSel b (xScale m L z):ℝ):ℂ)*f z) y = _ at D
 have F:zfilter b m L f=fun z=>(sqrt m:ℂ)*((filtSel b (xScale m L z):ℝ):ℂ)*f z:=by funext z;simp[zfilter,Complex.ofReal_mul]
 constructor
 · change deriv (zfilter b m L f) y=_
   rw[F,D];simp only[Complex.real_smul,Complex.ofReal_mul,Complex.ofReal_div,Complex.ofReal_neg,Complex.ofReal_pow,Function.comp_apply,x];
   ring
 · change (rate b:ℂ)*zfilter b m L f y=_
   rw[F]
   dsimp only
   rw[quotient_sel b]
   simp only[Complex.real_smul,Complex.ofReal_mul];ring
/-- The trace form estimated on the polar exterior is exactly the sum of
squared norms of the two literal paper windows and their actual derivatives,
divided by the absolute physical density. -/
theorem filtered_as_physical {m L y:ℝ}{f:ℝ→ℂ}{v:ℂ}(ln:L≠0)(mp:0<m)(wn:wScale L y≠0)(hf:HasDerivAt f v y):
 (‖originalCG false false m L f y‖^2+‖originalCG true false m L f y‖^2+
  ‖originalCG false true m L f y‖^2+‖originalCG true true m L f y‖^2)/|wScale L y|=
 filteredEnergy m (cos (y/L)) (xScale m L y) v (((xScale m L y:ℝ):ℂ)*f y):=by
 obtain ⟨a,b⟩:=trueG_jet false ln mp.ne' wn hf
 obtain ⟨c,d⟩:=trueG_jet true ln mp.ne' wn hf
 rw[a,b,c,d]
 have sm(z:ℂ):‖sqrt m • z‖^2=m*‖z‖^2:=by rw[norm_smul,Real.norm_eq_abs,mul_pow,sq_abs,Real.sq_sqrt mp.le]
 simp only[sm]
 have ax:|xScale m L y|=m/|wScale L y|:=by rw[xScale,abs_div,abs_of_pos mp]
 unfold filteredEnergy
 rw[ax]
 simp only[filtSel,dselect,qselect,rate,rN,Bool.false_eq_true,ite_false,ite_true]
 norm_num1 <;> ring
theorem real_exterior_costs {m k L:ℕ}(high:310≤m+1)(top:m+1+k<L)(w:Fin (k+1)→ℂ){y:ℝ}
 (hs:sin (y/L)≠0)(cut:287/250≤ |xScale (m+1) L y|):
 let f:=nativePsi (m+1) k L w;let M:ℝ:=m+1
 M^2*(‖originalCG false false M L f y‖^2+‖originalCG true false M L f y‖^2+
 ‖originalCG false true M L f y‖^2+‖originalCG true true M L f y‖^2)/|wScale L y|
 ≤25/10^6*nativeEnergy m k w:=by
 let M:ℝ:=m+1
 have mp:0<M:=by dsimp[M];positivity
 have lp:0<(L:ℝ):=by exact_mod_cast (by omega:0<L)
 have wn:wScale L y≠0:=mul_ne_zero lp.ne' hs
 have cone: |xScale M L y| *(L:ℝ)*|sin (y/L)|≤((m+1:ℕ):ℝ):=by
   suffices |xScale M L y| *((L:ℝ)*|sin (y/L)|)=M by push_cast;dsimp[M] at this;rw[mul_assoc,this]
   rw[xScale,wScale,abs_div,abs_of_pos mp,abs_mul,abs_of_pos lp,div_mul_cancel₀ _ (mul_ne_zero lp.ne' (abs_ne_zero.mpr hs))]
 have E:=transformed_external high top w hs (abs_cos_le_one (y/L)) cut cone
 have eq:=filtered_as_physical lp.ne' mp wn (physical_jet (m:=m) (L:=L) w y)
 rw[physical_east] at eq
 simp only[Nat.cast_add,Nat.cast_one] at E
 dsimp only
 rw[mul_div_assoc,eq]
 exact E.1
#print axioms real_exterior_costs
end
end SphericalDesigns.Mask.Tail

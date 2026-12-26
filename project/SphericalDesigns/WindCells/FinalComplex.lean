import SphericalDesigns.WindCells.ComplexPhysical
import SphericalDesigns.WindCells.All
namespace SphericalDesigns.Mask.Sample
open Real Finset Coefficients
noncomputable section
set_option maxHeartbeats 1500000
/-- Unconditional directly differentiated complex two-point frame inequality. -/
theorem physical_complex_eleven
 {m L c a b:ℝ}{v u:ℂ}{f:ℝ→ℂ}(mass:310≤m)(lp:0<L)(wc:0<wScale L c)
 (hi:xScale m L c≤1152/1000)(da:|a-c|≤3/5)(db:|b-c|≤3/5)
 (fa:HasDerivAt f v a)(fb:HasDerivAt f u b):
 let X:=((xScale m L a:ℝ):ℂ)*f a;let Y:=((xScale m L b:ℝ):ℂ)*f b
 fourReal (fun j ch=>(betaN ch:ℝ)/1000*N ((originalCG j ch m L f a+originalCG j ch m L f b)/2)+
  (etaN ch:ℝ)/1000*N ((originalCG j ch m L f a-originalCG j ch m L f b)/2))+
 wScale L c*((Bwin (xScale m L a))^2/50*(N v+N X)+(Bwin (xScale m L b))^2/50*(N u+N Y)) ≤
 wScale L c*∑i:Fin 4,boundR (decide (xScale m L c<324/1000)) i*N (pack2 v X u Y i):=by
 have h:=source_complex central_all ordinary_all mass lp wc hi da db fa fb
 have ga:0<wScale L a:=(ratio_interval mass wc hi ((true_angle lp a c).trans da)).1
 have gb:0<wScale L b:=(ratio_interval mass wc hi ((true_angle lp b c).trans db)).1
 have mne:m≠0:=by linarith
 dsimp only at h ⊢
 simp_rw[cG_is_original _ _ fa lp.ne' mne ga.ne',cG_is_original _ _ fb lp.ne' mne gb.ne'] at h
 exact h
#print axioms physical_complex_eleven
end
end SphericalDesigns.Mask.Sample

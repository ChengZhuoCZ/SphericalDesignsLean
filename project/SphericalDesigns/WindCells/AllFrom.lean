import SphericalDesigns.WindCells.Equation
namespace SphericalDesigns.Mask.Sample
open Real Coefficients
noncomputable section
set_option maxHeartbeats 1000000
/-- Page 35 holds for all actual displaced retained pairs, including the
threshold at .324, where only the ordinary lower diagonal is used. -/
theorem source_eleven (central_all:bounded 0 2592 true) (ordinary_all:bounded 2592 9216 false)
 {m L c a b v u:ℝ}{f:ℝ→ℝ}(mass:310≤m)(lp:0<L)(center:0<wScale L c)
 (hi:xScale m L c≤1152/1000)
 (da:|a-c|≤3/5)(db:|b-c|≤3/5)(fa:HasDerivAt f v a)(fb:HasDerivAt f u b):
 let wc:=wScale L c
 let ca:=xScale m L a*f a
 let cb:=xScale m L b*f b
 fourReal (fun j ch=>
  (betaN ch:ℝ)/1000*((trueG j ch m L f a+trueG j ch m L f b)/2)^2+
  (etaN ch:ℝ)/1000*((trueG j ch m L f a-trueG j ch m L f b)/2)^2)+
 wc*((Bwin (xScale m L a))^2/50*(v^2+ca^2)+(Bwin (xScale m L b))^2/50*(u^2+cb^2)) ≤
 wc*∑i:Fin 4,boundR (decide (xScale m L c < 324/1000)) i*(pack2 v ca u cb i)^2:=by
 by_cases center_case:xScale m L c<324/1000
 · simp only[decide_eq_true_eq.mpr center_case]
   apply equation_eleven_guard central_all mass lp center hi _ _ da db fa fb
   · norm_num[net];exact div_nonneg (by linarith) center.le
   · norm_num[net];linarith only[center_case]
 · simp only[decide_eq_false_iff_not.mpr center_case]
   apply equation_eleven_guard ordinary_all mass lp center hi _ _ da db fa fb
   · norm_num[net];linarith only[le_of_not_gt center_case]
   · norm_num[net];linarith only[hi]
#print axioms source_eleven
end
end SphericalDesigns.Mask.Sample

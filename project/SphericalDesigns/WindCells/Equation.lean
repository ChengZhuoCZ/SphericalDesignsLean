import SphericalDesigns.WindCells.Transformation
namespace SphericalDesigns.Mask.Sample
open Real Coefficients
noncomputable section
set_option maxHeartbeats 1000000
/-- For arbitrary latitude locations within 0.6 scaled units of the center,
evaluate the actual two filtered functions and their derivatives. -/
theorem equation_eleven_guard {l r:ℤ}{central:Bool}(H:bounded l r central)
 {m L c a b v u:ℝ}{f:ℝ→ℝ}(mass:310≤m)(lp:0<L)(center:0<wScale L c)
 (hi:xScale m L c≤1152/1000)(left:(l:ℝ)/net≤xScale m L c)(right:xScale m L c≤(r:ℝ)/net)
 (da:|a-c|≤3/5)(db:|b-c|≤3/5)(fa:HasDerivAt f v a)(fb:HasDerivAt f u b):
 let wc:=wScale L c
 let ca:=xScale m L a*f a
 let cb:=xScale m L b*f b
 fourReal (fun j ch=>
  (betaN ch:ℝ)/1000*((trueG j ch m L f a+trueG j ch m L f b)/2)^2+
  (etaN ch:ℝ)/1000*((trueG j ch m L f a-trueG j ch m L f b)/2)^2)+
 wc*((Bwin (xScale m L a))^2/50*(v^2+ca^2)+(Bwin (xScale m L b))^2/50*(u^2+cb^2)) ≤
 wc*∑i:Fin 4,boundR central i*(pack2 v ca u cb i)^2:=by
 dsimp only
 let wc:=wScale L c
 let x:=xScale m L c
 let y:=xScale m L a
 let z:=xScale m L b
 let A:=wc/wScale L a
 let B:=wc/wScale L b
 let p:=-(cos (a/L))*310/m
 let q:=-(cos (b/L))*310/m
 have M:0<m:=by linarith
 obtain ⟨Ha,⟨al,ar⟩,dy⟩:=ratio_interval mass center hi ((true_angle lp a c).trans da)
 obtain ⟨Hb,⟨bl,br⟩,dz⟩:=ratio_interval mass center hi ((true_angle lp b c).trans db)
 have e:=H (show 0≤x by exact div_nonneg M.le center.le) left right dy dz al ar bl br
    (true_phase m (a/L) mass) (true_phase m (b/L) mass) (pack2 v (y*f a) u (z*f b))
 rw[coherent,available_energy] at e
 have phys(j ch):trueG j ch m L f a=sqrt m*component (fields y) x A p j ch v (y*f a):=
   physical_G lp.ne' M center rfl Ha fa j ch
 have physb(j ch):trueG j ch m L f b=sqrt m*component (fields z) x B q j ch u (z*f b):=
   physical_G lp.ne' M center rfl Hb fb j ch
 have chan(j ch): (betaN ch:ℝ)/1000*((trueG j ch m L f a+trueG j ch m L f b)/2)^2+
  (etaN ch:ℝ)/1000*((trueG j ch m L f a-trueG j ch m L f b)/2)^2=
  wc*channelPair x ch (component (fields y) x A p j ch v (y*f a)) (component (fields z) x B q j ch u (z*f b)):=by
  rw[phys,physb,←mul_add,←mul_sub,mul_div_assoc,mul_div_assoc,mul_pow,mul_pow,Real.sq_sqrt M.le]
  have X :wc*x=m:=by dsimp[wc,x,xScale];field_simp
  unfold channelPair
  conv_rhs => rw[←mul_assoc,X]
  ring
 simp_rw[chan]
 have w:=mul_le_mul_of_nonneg_left e center.le
 change wc*trueEnergy x A B p q v (y*f a) u (z*f b) (fields y) (fields z)≤_ at w
 have E:(fields y 2)=Bwin y:=rfl
 have E':(fields z 2)=Bwin z:=rfl
 unfold trueEnergy fourReal at w
 rw[E,E'] at w
 unfold fourReal
 convert w using 1 <;>first | rfl | ring
#print axioms equation_eleven_guard
end
end SphericalDesigns.Mask.Sample

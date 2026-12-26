import SphericalDesigns.Box954.RowBudgets
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section
set_option maxHeartbeats 1000000
lemma abs_of_relative{v v₀ δ:ℝ}(h:|v-v₀|≤δ):|v|≤|v₀|+δ:=by
 have a:=abs_add_le v₀ (v-v₀)
 rw[show v₀+(v-v₀)=v by ring] at a;linarith only[a,h]
/-- Assemble the actual affine corrections in one real outward component.
No additivity is asserted of a non-affine motion; its fully evaluated
nonlinear source is the scalar n, with its own independent enclosure. -/
theorem conditioned_far_output (c:Fin 2)(j:Fin 504)(jl:58≤j.val)(ju:j.val≤445)
 {b n e p q A B s:ℝ}
 (orientation:|s|=1)
 (base:|b-(bas c.val j.val:ℝ)|≤(eB:ℝ))
 (nl:|n|≤(farLimit c.val:ℝ)+(ep:ℝ))
 (outer:|e|≤(295/100)*(ext:ℝ)*(rr c.val:ℝ))
 (pulseP:|p-(wes c.val j.val:ℝ)|≤(ea:ℝ))
 (pulseQ:|q-s*(wes c.val (503-j.val):ℝ)|≤(ea:ℝ))
 (ampP:|A|≤(amp:ℝ))(ampQ:|B|≤(amp:ℝ)):
 let out:=s*(b+n+e+p*A+q*B)
 ((rangeB c.val (min j.val (min (503-j.val) 125))).1:ℝ)<out ∧
 out<((rangeB c.val (min j.val (min (503-j.val) 125))).2:ℝ):=by
 dsimp only
 apply accepted_far c j jl ju
 rw[abs_mul,orientation,one_mul]
 have a:=anchor_row pulseP pulseQ ampP ampQ (by norm_num[amp,ea])
 rw[abs_mul,orientation,one_mul] at a
 have bbound:=abs_of_relative base
 have add0:=abs_add_le b n
 have add1:=abs_add_le (b+n) e
 have add2:=abs_add_le (b+n+e) (p*A+q*B)
 rw[show b+n+e+p*A+q*B=(b+n+e)+(p*A+q*B) by ring]
 apply add2.trans
 have Aabs (r:ℚ):((absR r:ℚ):ℝ)=|(r:ℝ)|:=by
   unfold absR;push_cast;rw[abs_eq_max_neg];first | rfl | exact max_comm ..
 unfold farBudgetQ
 simp only[Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat,Aabs]
 linarith only[a,bbound,add0,add1,nl,outer]
#print axioms conditioned_far_output
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

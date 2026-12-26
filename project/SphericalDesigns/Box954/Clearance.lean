import SphericalDesigns.TransitionGeometry
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section
set_option maxHeartbeats 400000
theorem source_clearance {L h x:ℝ}(j:Fin 504)(band:5929/1000≤h)
 (grid:π*L=(504+1/2)*h)(off:|x| ≤ (if j.val=0 ∨ j.val=503 then 8/100 else 9/10)):
 43/10≤((j.val:ℝ)+3/4)*h+x ∧ 43/10≤π*L-(((j.val:ℝ)+3/4)*h+x):=by
 have hp:0≤h:=by linarith
 have one(k:ℕ)(y:ℝ)(q:|y| ≤ (if k=0 then 8/100 else 9/10)):43/10≤((k:ℝ)+3/4)*h+y:=by
  by_cases z:k=0
  · subst k;simp only[if_true,Nat.cast_zero,zero_add] at q ⊢
    linarith only [band,(abs_le.mp q).1]
  · rw[if_neg z] at q
    have e:1≤(k:ℝ):=by exact_mod_cast (by omega:1≤k)
    have f:=mul_le_mul_of_nonneg_right e hp
    nlinarith only[band,f,(abs_le.mp q).1]
 let i:=503-j.val
 have same:((i:ℝ)+3/4)*h-x=π*L-(((j.val:ℝ)+3/4)*h+x):=by
  dsimp[i];rw[Nat.cast_sub (by omega),grid];push_cast;ring
 constructor
 · apply one
   by_cases j0:j.val=0 <;> by_cases j1:j.val=503 <;>simp [j0,j1] at off ⊢ <;>linarith
 · rw[←same,sub_eq_add_neg];apply one
   rw[abs_neg];by_cases iz:i=0
   · have j1:j.val=503:=by dsimp[i] at iz;omega
     rw[if_pos iz];simpa only[if_pos (Or.inr j1 : j.val=0 ∨ j.val=503)] using off
   · rw[if_neg iz]
     by_cases ends:j.val=0 ∨ j.val=503
     · rw[if_pos ends] at off;exact off.trans (by norm_num)
     · simpa only[if_neg ends] using off
#print axioms source_clearance
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

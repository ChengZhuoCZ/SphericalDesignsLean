import SphericalDesigns.WindTail.PolarCount
namespace SphericalDesigns.Mask.Tail
open Real Finset Set Coefficients Sample
noncomputable section
set_option maxHeartbeats 1100000
/-- Weight of a single near-pole ordinate grid, including its real
displacement. Doubling this bound covers both half periods. -/
theorem displaced_cap_weight {L m c h:ℝ}(lp:0<L)(mass:310≤m)(hl:592/100≤h)(hu:h≤6)
 (s:Finset ℕ)(s0:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤π*L)
 (cap:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤m/(144/125))(y:ℕ→ℝ)
 (d:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 h*∑j∈s,|wScale L (y j)| ≤ 6*m^2:=by
 have count:=pole_count lp mass hl s s0 cap
 have row(j)(hj:j∈s):|wScale L (y j)| ≤ m/(144/125)+9/10:=by
   exact (absolute_weight_lip lp _ _).trans (add_le_add (cap j hj) (d j hj))
 have A:=sum_le_sum row
 rw[sum_const,nsmul_eq_mul] at A
 have nr:0≤m/(144/125)+9/10:=by linarith
 have B:=mul_le_mul_of_nonneg_right count.le nr
 have C:= (mul_le_mul_of_nonneg_left A (by linarith:0≤h)).trans (mul_le_mul_of_nonneg_left B (by linarith:0≤h))
 have U:=mul_le_mul_of_nonneg_right hu (mul_nonneg (show 0≤47/100*m by linarith) nr)
 have mm:=mul_nonneg (sub_nonneg.mpr mass) (show 0≤m by linarith)
 linarith only[C,U,mm,mass]
lemma displacement_separation {h c:ℝ}(s:Finset ℕ)(y:ℕ→ℝ)
 (hh:59/10≤h)(d:∀j∈s,|y j-((j:ℝ)*h+c)|≤9/10):
 ∀i∈s,∀j∈s,i<j→y i+1≤y j:=by
 intro i hi j hj lt
 have ij:(i:ℝ)+1≤j:=by exact_mod_cast Nat.succ_le_of_lt lt
 have u:=mul_le_mul_of_nonneg_right ij (by linarith:0≤h)
 have dl:=(abs_le.mp (d i hi)).2; have dr:=(abs_le.mp (d j hj)).1
 linarith only[u,dl,dr,hh]
/-- Weight bounded below forces each displaced unit cell to remain strictly
inside the negative half of the period; no assumed integration domain. -/
lemma cell_inside {L m c y:ℝ}(lp:0<L)(mass:310≤m)(lo:π*L≤c)(hi:c≤2*π*L)
 (away:m/(144/125)≤|wScale L c|)(d:|y-c|≤9/10):
 π*L≤y-1/2 ∧ y+1/2≤2*π*L:=by
 have lb:=absolute_weight_lip lp c (π*L);have ub:=absolute_weight_lip lp c (2*π*L)
 have E0:wScale L (π*L)=0:=by rw[wScale,mul_div_cancel_right₀ _ lp.ne',sin_pi,mul_zero]
 have E1:wScale L (2*π*L)=0:=by rw[wScale,mul_div_cancel_right₀ _ lp.ne',sin_two_pi,mul_zero]
 rw[E0,abs_zero,zero_add,abs_of_nonneg (sub_nonneg.mpr lo)] at lb
 rw[E1,abs_zero,zero_add,abs_of_nonpos (sub_nonpos.mpr hi)] at ub
 obtain ⟨l,u⟩:=abs_le.mp d
 constructor <;> linarith only[away,lb,ub,mass,l,u]
#print axioms displaced_cap_weight
end
end SphericalDesigns.Mask.Tail

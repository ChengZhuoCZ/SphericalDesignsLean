import SphericalDesigns.Box954.OnePhysicalMotion
import SphericalDesigns.Box954.MotionData
import SphericalDesigns.Mass954.JointMotion
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Finset
noncomputable section
set_option maxHeartbeats 1550000

def radialWeight(T:ℝ)(n:ℕ):ℝ:= (13/100)*T^n/n.factorial+
 if n=0 then 0 else (T+85/1000)^(n-1)/(2*(n-1).factorial)
lemma radial_succ(T:ℝ)(k:ℕ):
  (((k:ℝ)+2)*T^(k+1)*(13/100)+((k:ℝ)+1)*(k+2)/2*(T+85/1000)^k) /
   ((k+2).factorial:ℝ)=radialWeight T (k+1):=by
 simp only[radialWeight,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
 rw[Nat.factorial_succ (k+1),Nat.factorial_succ k]
 push_cast
 have fk:(k.factorial:ℝ)≠0:=by positivity
 have kk:(k:ℝ)+1≠0:=by positivity
 have nn:(k:ℝ)+1+1≠0:=by positivity
 field_simp
 <;>ring
lemma radial_nonneg{T:ℝ}(t:0≤T)(n:ℕ):0≤radialWeight T n:=by
 unfold radialWeight;split_ifs <;>positivity
lemma Ring.term_motion{N θ}(G:Ring N θ)(n:ℕ)(x T:ℝ)(tp:0≤T)(xp:|x|≤T)
 (l:43/10≤954*θ)(r:43/10≤954*(π-θ))(total:G.power≤(85/1000:ℝ)^2):
 |motionNumer (n+1) x G.δ/(n+1).factorial|≤radialWeight T n*G.power:=by
 obtain ⟨pts,sw,dr⟩:=G.drift l r total
 cases n with
 |zero=>simpa only[motionNumer,zero_add,pow_one,add_sub_cancel_left,Nat.factorial_one,
                    Nat.cast_one,div_one,radialWeight,pow_zero,mul_one,
                    Nat.factorial_zero,ite_true,if_pos rfl,add_zero] using dr
 |succ k=>
   have endp (i:Fin N):|x+G.δ i|≤T+85/1000:=
      (abs_add_le ..).trans (add_le_add xp ((pts i).trans (G.small total i)))
   have sig:=Joint.local_scaled_motion k G.δ tp (by linarith:0<T+85/1000)
       xp endp (by norm_num:0≤(85/1000:ℝ)) sw dr
   have den:0<((k+2).factorial:ℝ):=by positivity
   rw[abs_div,abs_of_pos den,←radial_succ]
   simpa only[div_mul_eq_mul_div] using div_le_div_of_nonneg_right sig den.le
/-- One physical direction, summed over both real polygons and then weighted.
The two budget contributions are distinct but are never charged twice. -/
theorem paired_motion{N M:ℕ}{θ ψ:ℝ}(G:Ring N θ)(H:Ring M ψ)(n:ℕ)(x y T:ℝ)
 (tp:0≤T)(xp:|x|≤T)(yp:|y|≤T)
 (cl:43/10≤954*θ ∧ 43/10≤954*(π-θ))(cr:43/10≤954*ψ ∧ 43/10≤954*(π-ψ))
 (budget:G.power+H.power≤(85/1000:ℝ)^2):
 |(motionNumer (n+1) x G.δ+motionNumer (n+1) y H.δ)/(n+1).factorial|
   ≤radialWeight T n*(G.power+H.power):=by
 rw[add_div,mul_add]
 exact (abs_add_le ..).trans (add_le_add
   (G.term_motion n x T tp xp cl.1 cl.2 (by linarith only[budget,H.power_nonneg]))
   (H.term_motion n y T tp yp cr.1 cr.2 (by linarith only[budget,G.power_nonneg])))
theorem actual_weight(j:Fin 504)(k:ℕ):
 radialWeight (Transition.Geom.Raw.threshold (distIx j).val:ℝ) k=(motionW (seat j.val) k:ℝ):=by
 have same:(distIx j).val=seat j.val:=by change min 125 (min j.val (503-j.val)) = min j.val (min (503-j.val) 125);omega
 rw[same];unfold radialWeight motionW offRadius Transition.Geom.Raw.threshold radius
 simp only[beq_iff_eq]; split_ifs <;> push_cast <;> norm_num
#print axioms paired_motion
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

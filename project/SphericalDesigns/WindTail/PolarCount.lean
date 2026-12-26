import SphericalDesigns.WindTail.PoleSites
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Analysis.Real.Pi.Bounds
namespace SphericalDesigns.Mask.Tail
open Real Finset Coefficients
noncomputable section
set_option maxHeartbeats 800000
/-- Number of translated equally spaced sites in any closed interval. Both
boundary rounding remainders are handled by the finite extremal indices. -/
lemma grid_count (s:Finset ℕ){a b c h:ℝ}(pos:0<h)(ord:a≤b)
 (all:∀j∈s,a≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤b):
 (s.card:ℝ)*h≤b-a+h:=by
 classical
 by_cases e:s.Nonempty
 · let i:=s.min' e;let j:=s.max' e
   have inn:i∈s:=min'_mem _ _
   have jnn:j∈s:=max'_mem _ _
   have bounds:s⊆Icc i j:=by
     intro k hk;exact mem_Icc.mpr ⟨min'_le _ _ hk,le_max' _ _ hk⟩
   have cc:=card_le_card bounds
   have ij:i≤j:=min'_le_max' s e
   simp only[Nat.card_Icc] at cc
   have ci:s.card+i≤j+1:=by omega
   have CR:(s.card:ℝ)+(i:ℝ)≤(j:ℝ)+1:=by exact_mod_cast ci
   have C:=mul_le_mul_of_nonneg_right CR pos.le
   linarith only[C,(all i inn).1,(all j jnn).2]
 · rw[not_nonempty_iff_eq_empty.mp e];simp;linarith
/-- Page 36: on an entire half period (both polar caps), no more than
0.47m centers, with no endpoint/tie convention tacitly imposed. -/
lemma pole_count {L m c h:ℝ}(lp:0<L)(mass:310≤m)(grid:592/100≤h)
 (s:Finset ℕ)(ang:∀j∈s,0≤(j:ℝ)*h+c ∧ (j:ℝ)*h+c≤π*L)
 (pole:∀j∈s,|wScale L ((j:ℝ)*h+c)|≤m/(144/125)):
 (s.card:ℝ)<47/100*m:=by
 classical
 let z:=π*m/(2*(144/125))
 have z0:0≤z:=by dsimp[z];positivity
 let q:=fun j:ℕ=>(j:ℝ)*h+c≤z
 let A:=s.filter q
 let B:=s\A
 have hp:0<h:=by linarith
 have ac:=grid_count A hp z0 (fun j hj=> ⟨(ang j (mem_filter.mp hj).1).1,(mem_filter.mp hj).2⟩)
 have bc:=grid_count (c:=c) (h:=h) (a:=π*L-z) (b:=π*L) B hp (by linarith) (by
   intro j hj
   have sj: j∈s:=(mem_sdiff.mp hj).1
   have n:j∉A:=(mem_sdiff.mp hj).2
   have nf:¬q j:=fun h=>n (mem_filter.mpr ⟨sj,h⟩)
   have both:=cap_distance lp (ang j sj).1 (ang j sj).2 (pole j sj)
   change min _ _≤z at both
   have N:z<(j:ℝ)*h+c:=lt_of_not_ge nf
   obtain hh|hh:=min_le_iff.mp both
   · exact False.elim ((not_le_of_gt N) hh)
   · exact ⟨by linarith only[hh],(ang j sj).2⟩)
 have eq:s.card=B.card+A.card:=(card_sdiff_add_card_eq_card (filter_subset q s)).symm
 have eq':(s.card:ℝ)=(B.card:ℝ)+(A.card:ℝ):=by exact_mod_cast eq
 have upper:(s.card:ℝ)*h≤2*z+2*h:=by rw[eq'];linarith only[ac,bc]
 have piB:=mul_le_mul_of_nonneg_right pi_lt_d4.le (show 0≤m by linarith)
 have vv:(s.card:ℝ)-2≤(π*m/(144/125))/h:=by
   apply (le_div_iff₀ hp).2
   calc
    _=(s.card:ℝ)*h-2*h:=by ring
    _≤2*z:=sub_le_iff_le_add.mpr upper
    _=π*m/(144/125):=by dsimp[z];ring
 have bound:π*m/(144/125)/h < (47/100)*m-2:=by
   apply (div_lt_iff₀ hp).2
   have D:=mul_le_mul_of_nonneg_left grid (show 0≤47/100*m-2 by linarith)
   linarith only[D,piB,mass]
 linarith only[vv,bound]
#print axioms pole_count
end
end SphericalDesigns.Mask.Tail

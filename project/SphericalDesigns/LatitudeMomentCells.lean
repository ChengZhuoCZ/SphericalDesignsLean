import SphericalDesigns.LatitudeExteriorRealFormula
import SphericalDesigns.LatitudeFFTArithmetic
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic
open Real Finset SphereCert.Support
noncomputable section
set_option maxHeartbeats 1700000
lemma sign_even(n:ℕ):(signq (2*n):ℝ)=(-1:ℝ)^n:=by
 induction n with
 |zero=>simp[signq]
 |succ n ih=>rw[Nat.mul_succ,signq,Int.cast_neg,ih,pow_succ];ring
lemma sign_odd(n:ℕ):signq (2*n+1)=0:=by
 induction n with
 |zero=>decide
 |succ n ih=> rw[show 2*(n+1)+1=(2*n+1)+2 by omega,signq,ih,neg_zero]
lemma mom2(n:ℕ):momentQ (2*n)=moments n:=by simp[momentQ]
def term(j:ℕ)(s:ℝ):ℝ:=(-1:ℝ)^j*s^(2*j)*(moments j:ℝ)/((2*j).factorial:ℝ)
lemma poly_even(n:ℕ)(s:ℝ):poly (2*n+1) s=∑j∈range (n+1),term j s:=by
 induction n with
 |zero=>norm_num[poly,term,moments,momentQ,Finset.sum_range_succ,signq]
 |succ n ih=>
  unfold poly at ih ⊢
  rw[show 2*(n+1)+1+1=(2*n+1+1)+1+1 by omega,sum_range_succ,sum_range_succ,ih,
   show 2*n+1+1+1=2*(n+1)+1 by omega,sign_odd,Int.cast_zero,zero_mul,zero_div,zero_mul,add_zero,
   show 2*n+1+1=2*(n+1) by omega,sign_even,mom2]
  conv_rhs=>rw[sum_range_succ]
  unfold term;ring
lemma next(j:ℕ)(s:ℝ):term (j+1) s= -(term j s*s^2)/(400*(2*j+2)*(2*j+25)):=by
 unfold term
 rw[moments,Nat.mul_succ,Nat.factorial_succ,Nat.factorial_succ,pow_succ,pow_add]
 push_cast
 have a:(0:ℝ)<(2*j).factorial:=by exact_mod_cast Nat.factorial_pos (2*j)
 have b:(0:ℝ)<2*(j:ℝ)+25:=by positivity
 have c:(0:ℝ)<2*(j:ℝ)+1:=by positivity
 have d:(0:ℝ)<2*(j:ℝ)+1+1:=by positivity
 field_simp [a.ne',b.ne',c.ne',d.ne'];ring
def directScan(Q:ℕ)(sq:ZBox):ℕ→ ZBox×ZBox
 | 0=>(⟨Q,Q⟩,⟨Q,Q⟩)
 | j+1=>let last:=directScan Q sq j
        let t:=divPos (negB (mulOut Q last.1 sq)) (400*(2*j+2)*(2*j+25))
        (t,plusB last.2 t)
theorem scan_sound {Q:ℕ}(qp:0<Q){v:ℝ}{sq:ZBox}(h:sq.Holds Q (v^2))(n:ℕ):
 ((directScan Q sq n).1).Holds Q (term n v) ∧
 ((directScan Q sq n).2).Holds Q (∑j∈range (n+1),term j v):=by
 induction n with
 |zero=>simp[directScan,term,moments,ZBox.Holds]
 |succ j ih=>
  have z:=divPos_sound (s:=(Q:ℤ)) (d:=400*(2*(j:ℤ)+2)*(2*j+25)) (by positivity)
    (negB_sound (mulOut_sound (by exact_mod_cast qp) ih.1 h))
  rw[next];simp only[Int.cast_mul,Int.cast_add,Int.cast_ofNat,Int.cast_natCast] at z
  change _ ∧ (plusB _ _).Holds _ _
  rw[Finset.sum_range_succ]
  exact ⟨z,plusB_sound ih.2 (by rw[next];exact z)⟩
theorem direct_sound {Q:ℕ}(qp:0<Q){v:ℝ}{cell:ZBox}(hc:cell.Holds Q v)(hv:|v|≤800)(n:ℕ)
 (cut:40^(2*n+2)*Q≤(2*n+2).factorial):
 (padOne (directScan Q (mulOut Q cell cell) n).2).Holds Q (rc v):=by
 have hc2:=mulOut_sound (by exact_mod_cast qp : 0<(Q:ℤ)) hc hc
 rw[←sq] at hc2
 have q:=series_error (2*n+1) v
 rw[poly_even] at q
 apply padOne_sound qp (scan_sound qp hc2 n).2 (q.trans ?_)
 have m:|v| * D≤40:=by unfold D;linarith
 have pos:(0:ℝ)<(2*n+2).factorial:=by exact_mod_cast Nat.factorial_pos _
 have qp':(0:ℝ)<Q:=by exact_mod_cast qp
 change _/((2*n+2).factorial:ℝ)≤_
 rw[div_le_div_iff₀ pos qp',one_mul]
 exact (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (mul_nonneg (abs_nonneg _) dpos.le) m _) qp'.le).trans (by exact_mod_cast cut)
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic

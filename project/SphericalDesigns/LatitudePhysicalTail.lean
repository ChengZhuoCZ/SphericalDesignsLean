import SphericalDesigns.LatitudeAllMajorants
import SphericalDesigns.LatitudeLinearProjection
namespace SphericalDesigns.Construction
open Real Finset Transition.Geom
noncomputable section
/-- The 0.9^n majorant in every instantiated box, including the end where the physical
spread is exactly zero and the stored Y is not the true second moment. -/
theorem Latitude.physical_cell_all (r:Raw){b:ℤ}{d:ℕ}(h:r.checkCell b d)(hm:r.monomialCell b d)
    (hb:(b:ℝ)≤2500){m X Y s:ℝ}(hin:r.represented X Y)(bm:(b:ℝ)≤m)(small:d<21→m=(b:ℝ))
    (hs:s^2=1/4+2*(if d=0 then ((X/m)^2-1/4)/2 else Y/m)-(X/m)^2)
    (n:ℕ)(hn:2≤n):
    m*|rawMoment n (X/m) s-originLinear n (X/m) (if d=0 then ((X/m)^2-1/4)/2 else Y/m)|≤
       2500*(9/10:ℝ)^n/n.factorial:=by
  let v:=if d=0 then ((X/m)^2-1/4)/2 else Y/m
  let p:=fun i j k=>decide (2≤termDegree n i j k)
  have pb:(0:ℝ)<b:=by exact_mod_cast h.1
  have pm:=pb.trans_le bm
  have hc: m*|expanded n p (X/m) v (-(X/m)^2)|≤2500*(9/10:ℝ)^n:=by
    by_cases zero:d=0
    · have be:=small (by omega)
      have sc:=Raw.monomial_scale r h hm hin bm small
      have tr:=absolute_envelope n p (X/m) v
      have h0:0≤|X/m|+sqrt (1/4+2*|v|+(X/m)^2):=by positivity
      have l0:=pow_le_pow_left₀ h0 (show |X/m|+sqrt (1/4+2*|v|+(X/m)^2)≤9/10 from sc.le) n
      calc _≤m*(9/10:ℝ)^n:=mul_le_mul_of_nonneg_left (tr.trans l0) pm.le
           _≤_:=mul_le_mul_of_nonneg_right (by linarith only[be,hb]) (by positivity)
    · have sc:=Raw.monomial_scale r h hm hin (m:=(b:ℝ)) le_rfl (fun _=>rfl)
      dsimp only at sc;simp only[if_neg zero] at sc
      have a:=weighted_all n pb bm (X:=X) (Y:=Y) (U:=|X|) (V:=|Y|) le_rfl le_rfl
      have zz:|X|/(b:ℝ)=|X/(b:ℝ)|:=by rw[abs_div,abs_of_pos pb]
      have vv:|Y|/(b:ℝ)=|Y/(b:ℝ)|:=by rw[abs_div,abs_of_pos pb]
      rw[zz,vv,sq_abs] at a
      have left:=pow_le_pow_left₀ (show 0≤|X/(b:ℝ)|+sqrt (1/4+2*|Y/(b:ℝ)|+(X/(b:ℝ))^2) by positivity) sc.le n
      simp only[v,if_neg zero];exact a.trans (mul_le_mul hb left (by positivity) (by norm_num))
  rw[real_nonlinear n hn _ _ _ hs];change m*|_/(n.factorial:ℝ)|≤_
  rw[abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) _),mul_div_assoc']
  exact div_le_div_of_nonneg_right hc (by positivity)

namespace Transition.Geom
private theorem all_raw_small:
    ∀k:Fin 26,∀j:Fin 21,(Mass.originalMassRows[k.val]!).getD j.val 0≤2500:=by decide +kernel
private theorem all_bulk_small:∀d:Fin 126,integerLow d.val≤2500:=by decide +kernel
theorem mass0_cap (k:Fin 26)(d:Fin 126):(mass0 k d:ℝ)≤2500:=by
  have cap:mass0 k d≤2500:=by
    unfold mass0;split
    · next h=>exact_mod_cast all_raw_small k ⟨d.val,h⟩
    · exact all_bulk_small d
  exact_mod_cast cap

theorem native_moment_tail (i:Fin 50)(d:Fin 126){m X Y s:ℝ}
    (hin:(atRing (Tables.grid (index i)) d).represented X Y)
    (small:d.val<21→m=(((Mass.originalMassRows[Mass.rowIx i]!).getD d.val 0:ℕ):ℝ))
    (rounded:21≤d.val→2*(Mass.period i:ℝ)^2*sin (spacing i/(4*Mass.period i))*
      sin (spacing i*(site d.val:ℝ)/Mass.period i)-adjust d.val≤m)
    (hs:s^2=1/4+2*(if d.val=0 then ((X/m)^2-1/4)/2 else Y/m)-(X/m)^2)(n:ℕ)(hn:2≤n):
    m*|Latitude.rawMoment n (X/m) s-Latitude.originLinear n (X/m) (if d.val=0 then ((X/m)^2-1/4)/2 else Y/m)|≤
       2500*(9/10:ℝ)^n/n.factorial:=by
  apply Latitude.physical_cell_all _ (Tables.all_grid (index i) d) (Tables.all_monomials (index i) d)
    (mass0_cap ..) hin _ _ hs n hn
  · by_cases hh:d.val<21
    · simp[mass0,hh,small hh,index]
    · simp only[mass0,if_neg hh];exact physical_mass (Nat.le_of_lt_succ d.isLt) (rounded (by omega))
  · intro hh;simp[mass0,hh,index,small hh]
end Transition.Geom
end
end SphericalDesigns.Construction

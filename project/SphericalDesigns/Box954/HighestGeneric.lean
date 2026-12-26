import SphericalDesigns.Box954.PriceMagnitude
import SphericalDesigns.Box954.SlicedLongitude
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 700000
lemma generic_bin_budget (k:Fin 953)(N d:ℕ)[NeZero N](a b c f:OrderSlot→ℂ):
 pairBudget N d (cut k a) (cut k b) (cut k c) (cut k f)=
 (N:ℝ)*(if (k.val+1:ZMod N)= -(k.val+1:ZMod N) then 1 else 2)*
 (circularPrice k N d (k.val+1) a c true+circularPrice k N d (k.val+1) b f false):=by
 rw[pairBudget,dif_neg (NeZero.ne N),sum_add_distrib]
 change (N:ℝ)*((∑r:ZMod N,circularPrice k N d r a c true)+(∑r:ZMod N,circularPrice k N d r b f false))=_
 rw[bin_pair,bin_pair];ring
lemma generic_lane_norm(k:Fin 953)(N:ℕ)(r:ℤ)(a c:OrderSlot→ℂ)(dir:Bool)(u:Fin 953⊕Fin 953)(hu:u=.inl k∨u=.inr k)
 {X:ℝ}(ha:‖unsignedRows a k‖≤X)(hc:‖unsignedRows c k‖≤X):
 ‖jointLane dir N r a c u‖≤X/2:=by
 have signed(f:Fin 953→ℂ):‖signedAmp f u‖=‖f k‖/2:=by
  rcases hu with h|h <;>subst u <;>simp[signedAmp,norm_div]
 have sig:‖(if dir then 1 else -1:ℂ)‖=1:=by cases dir <;>norm_num
 rw[jointLane,norm_div,Complex.norm_ofNat,div_le_div_iff_of_pos_right (by norm_num)]
 apply (norm_add_le ..).trans
 rw[norm_mul,norm_mul,sig,norm_zpow, norm_neg,norm_one,one_zpow,one_mul,one_mul,signed,signed]
 linarith
lemma bounded_atoms(k:Fin 953)(s:Finset (Fin 953⊕Fin 953))(f:(Fin 953⊕Fin 953)→ℝ){B:ℝ}
 (b:B≤0)(h:∀ u,u∈s→(u=.inl k∨u=.inr k)→B≤f u):
 2*B≤bothAtoms k s f:=by
 have a:B ≤ if Sum.inl k∈s then f (.inl k) else 0:=by split <;>first|exact h _ ‹_› (.inl rfl)|exact b
 have c:B ≤ if Sum.inr k∈s then f (.inr k) else 0:=by split <;>first|exact h _ ‹_› (.inr rfl)|exact b
 unfold bothAtoms;linarith only[a,c]
theorem loose_bin_bound(k:Fin 953)(N d:ℕ)[NeZero N](r:ZMod N)(a c:OrderSlot→ℂ)(dir:Bool)
 {X:ℝ}(ha:‖unsignedRows a k‖≤X)(hc:‖unsignedRows c k‖≤X):
 -2*10^9*X^2≤circularPrice k N d r a c dir:=by
 have xp:0≤X:=(norm_nonneg _).trans ha
 have B:-(10^9:ℝ)*(X/2)^2≤0:=mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
 have hr:=representative_half r
 have one(ch:Bool): 2*(-(10^9:ℝ)*(X/2)^2)≤bothAtoms k (signedBin N (representativeMag r)) (fun u=>
  realWeights N (representativeMag r) (rulePlan d N (representativeMag r) dir) ch u * ‖jointLane ch N (representativeMag r) a c u‖^2):=by
  apply bounded_atoms _ _ _ B
  intro u hu hk
  have w:=physical_weights_bounded (Nat.pos_of_ne_zero (NeZero.ne N)) (by omega:representativeMag r≤N) d dir ch u hu
  have v:=(sq_le_sq₀ (norm_nonneg _) (by positivity)).mpr (generic_lane_norm k N (representativeMag r) a c ch u hk ha hc)
  exact (mul_le_mul_of_nonpos_left v (by norm_num:-(10^9:ℝ)≤0)).trans (mul_le_mul_of_nonneg_right w (sq_nonneg _))
 unfold circularPrice price;split
 · exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (sq_nonneg _)
 · rw[slice_stencil,pairedStencil];linarith only[one true,one false]
#print axioms loose_bin_bound
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

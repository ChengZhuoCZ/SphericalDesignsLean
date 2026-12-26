import SphericalDesigns.Box954.PhysicalTailSource
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset
noncomputable section
set_option maxHeartbeats 900000
namespace AtSite
variable (P:(j:Fin 504)→AtSite j)
lemma scaled_full(n:Fin 15)(i:Fin 504):
 (srcs:ℂ)*fullWord P (n.val+1) i=signedWorld P n i:=by
 unfold fullWord signedWorld;dsimp only
 rw[←Complex.ofReal_intCast,←Complex.ofReal_mul]
 split_ifs <;>push_cast <;>ring
/-- From -505 through 1008 inclusive the single-period and the windowed
diagrams coincide: none of the 505 exterior bins is silently mirrored. -/
theorem true_support(n:Fin 15)(i:ℤ)(lo : (-505 : ℤ) ≤ i) (hi : i < 1009):
 (srcs:ℂ)*wrapped P (n.val+1) i=extWorld P n i:=by
 by_cases neg:i<0
 · have modf: i%1009=i+1009:=by
    have h:(i+1009)%1009=i+1009:=Int.emod_eq_of_lt (by omega) (by omega)
    simpa only[Int.add_emod_right] using h
   unfold wrapped extWorld;rw[dif_neg (by rw[modf];omega),dif_neg (by omega),mul_zero]
 · have mh:i%1009=i:=Int.emod_eq_of_lt (by omega) hi
   unfold wrapped extWorld;rw[mh]
   by_cases p:i<504
   · rw[dif_pos (by omega),dif_pos (by omega)];exact scaled_full P n _
   · rw[dif_neg (by omega),dif_neg (by omega),mul_zero]
/-- Every reduced finite stencil on any physical latitude is alias-free for
the retained half-open range only; the true infinite tail is handled separately. -/
theorem retained_site(n:Fin 15)(r:Fin 504)(i:Fin 250):
 (srcs:ℂ)*wrapped P (n.val+1) ((r.val:ℤ)-offs i)=extWorld P n ((r.val:ℤ)-offs i):=by
 apply true_support <;>unfold offs <;>omega
#print axioms retained_site
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

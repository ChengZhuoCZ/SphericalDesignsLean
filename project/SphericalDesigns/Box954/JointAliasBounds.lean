import SphericalDesigns.Box954.PhysicalPairs
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Complex FiniteBand Staggered
noncomputable section
def jointLane(B:Bool)(N:ℕ)(r:ℤ)(A C:OrderSlot→ℂ)(u:Fin 953⊕Fin 953):ℂ:=
 (signedAmp (unsignedRows A) u+(if B then 1 else -1)*(-1:ℂ)^aliasIx N r u*signedAmp (unsignedRows C) u)/2
def signedLower (N:ℕ)(r:ℤ)(A C:OrderSlot→ℂ)(w v:(Fin 953⊕Fin 953)→ℝ):ℝ:=
 2*((∑u∈signedBin N r,w u*‖jointLane true N r A C u‖^2)+(∑u∈signedBin N r,v u*‖jointLane false N r A C u‖^2))
theorem physical_pair_minorant(N:ℕ)[NeZero N](r:ℤ)(s:ℝ)(A C:OrderSlot→ℂ)(w v:(Fin 953⊕Fin 953)→ℝ)
 (hw:Fits (signedBin N r) w)(hv:Fits (signedBin N r) v):
 signedLower N r A C w v≤
 ‖foldedAmplitudes ord A s (r:ZMod N)‖^2+‖foldedAmplitudes ord C (s+1/2) (r:ZMod N)‖^2:=by
 let φ u:=phaseZ (r+aliasIx N r u*N) (anchorAngle N s)
 have z(u):‖φ u‖=1:=unitZ _ _
 have p (b:Bool)(W:(Fin 953⊕Fin 953)→ℝ)(h:Fits (signedBin N r) W):
    (∑u∈signedBin N r, W u*‖jointLane b N r A C u‖^2)≤‖∑u∈signedBin N r,φ u*jointLane b N r A C u‖^2:=by
   have t:=minorant _ _ h (fun u=>φ u*jointLane b N r A C u)
   simpa only[norm_mul,z,one_mul] using t
 rw[two_polygon_energy]
 unfold signedLower;apply mul_le_mul_of_nonneg_left _ (by norm_num)
 have h:=add_le_add (p true w hw) (p false v hv)
 simpa only[jointLane,Bool.true_eq_false,if_false,if_true,Bool.false_eq_true,one_mul,
      neg_one_mul,neg_mul,←sub_eq_add_neg,φ] using h
#print axioms physical_pair_minorant
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

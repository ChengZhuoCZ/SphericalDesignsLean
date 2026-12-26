import SphericalDesigns.ExactC313.ConditionalBridge
import SphericalDesigns.Interval.LastBlock313Verified
open scoped BigOperators
namespace SphericalDesigns.ExactC313
open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open LastBlock
noncomputable section

/-- Every genuine normalized derivative sample in this whole endpoint matrix
is enclosed in its own integer dyadic cell; this is unconditional. -/
theorem trueBlock_cells (r:Fin 652) (i:Fin 21) :
    |1099511627776*trueBlock r i-Ar r i|≤1 :=by
  apply rescale_cell r i
  have h:=F313.verifiedAll r i
  have b:=F313.source_nonpolar r
  have eq : F313.actual r i=trueBlock r i:=translatedBlock r i b.1 b.2
  rwa[eq] at h

/-- One full actual endpoint of Appendix C. Lower bound for the signed
quadratic form built from the original real spherical gradients, original angular
data, true weights and both signs, not from an arbitrary matrix within cells.
The degree-313 construction itself uses many other endpoints. -/
theorem true_endpoint_lower (x:Fin 21→ℝ) (hx:(∑ i,(x i)^2)=1) :
    (3:ℝ)/500 < ∑ k:Fin 652, (if 0<(selectedCoeff (F313.rawRow k) (F313.tag k)).n then (1:ℝ) else -1) *
        (∑ i:Fin 21, trueBlock k i*x i)^2 :=by
  have w (k:Fin 652): wr k = (if 0<(selectedCoeff (F313.rawRow k) (F313.tag k)).n then (1:ℝ) else -1) :=by
    have a:Wi k= (if 0<(selectedCoeff (F313.rawRow k) (F313.tag k)).n then 1 else -1):=
      (signs_match k).symm.trans (F313.positive_denominators k).2.2.2
    unfold wr;rw[a]; split_ifs <;> norm_num
  simpa only [w] using real_enclosed_endpoint trueBlock trueBlock_cells x hx
end
end SphericalDesigns.ExactC313

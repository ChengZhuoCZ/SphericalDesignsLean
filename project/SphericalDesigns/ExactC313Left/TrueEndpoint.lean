import SphericalDesigns.ExactC313Left.CenterMatch
import SphericalDesigns.ExactC313.TrueEndpoint
import SphericalDesigns.Interval.LeftFromRight313
open scoped BigOperators
namespace SphericalDesigns.ExactC313Left
open SphereCert.Support SphereCert.Support.Seed313 SphereCert.Support.Seed313.Endpoint
open LastBlock
noncomputable section

/-- Interpolants operate on the fixed base-order radial coefficient vector;
only the meridional row amplitude of the normalized test varies. -/
def rowScale (s:ℝ) (r:Fin 652):ℝ:=if (F313.tag r).east then 1 else 313/s

def trueBlock (s:ℝ)(r:Fin 652)(i:Fin 21):ℝ:=
    rowScale s r*ExactC313.trueBlock r i

lemma right_scale (r:Fin 652) : rowScale 313 r=1 :=by
  cases h:(F313.tag r).east <;> norm_num [rowScale,h]

lemma left_scale (r:Fin 652): rowScale 293 r=(F313.nScale (F313.tag r).east:ℝ)/293:=by
  cases h:(F313.tag r).east <;> norm_num [rowScale,F313.nScale,h]

lemma analyticLeft (r:Fin 652)(i:Fin 21):F313.geomLeft r i=trueBlock 293 r i:=by
  have b:=F313.source_nonpolar r
  have e:F313.actual r i=ExactC313.trueBlock r i:=ExactC313.translatedBlock r i b.1 b.2
  calc
    F313.geomLeft r i=(F313.nScale (F313.tag r).east:ℝ)/293*F313.actual r i:=F313.true_left_rescaled r i
    _=rowScale 293 r*ExactC313.trueBlock r i:=congrArg₂ (·*·) (left_scale r).symm e
    _=trueBlock 293 r i:=rfl

theorem trueBlock_cells (r:Fin 652) (i:Fin 21) :
    |1099511627776*trueBlock 293 r i-Ar r i|≤2 :=by
  have h:=F313.verifiedLeft r i
  rw[analyticLeft,centers_match,S] at h
  unfold Ar
  norm_num only [Nat.reducePow,Int.reducePow,Int.cast_ofNat,Nat.cast_ofNat] at h
  rcases abs_lt.mp h with ⟨lo,hi⟩
  rw[abs_le];constructor <;> linarith

def trueSign (r:Fin 652):ℝ:=
    if 0<(selectedCoeff (F313.rawRow r) (F313.tag r)).n then 1 else -1

lemma signSemantic (k:Fin 652) : wr k=trueSign k:=by
  have a:Wi k= (if 0<(selectedCoeff (F313.rawRow k) (F313.tag k)).n then 1 else -1):=
    (signs_match k).symm.trans (F313.positive_denominators k).2.2.2
  unfold wr trueSign;rw[a];split_ifs <;> norm_num

theorem true_left_lower (x:Fin 21→ℝ) (hx:(∑ i,(x i)^2)=1):
    3/500 < ∑ k:Fin 652, trueSign k*(∑ i, trueBlock 293 k i*x i)^2:=by
  simpa only[signSemantic] using real_enclosed_endpoint (trueBlock 293) trueBlock_cells x hx
end
end SphericalDesigns.ExactC313Left

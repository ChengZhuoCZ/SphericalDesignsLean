import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
namespace SphericalDesigns.Construction.Latitude.ProjectedAlgebra
/-- A cosine is the same observable at k and −k. Consequently neither
real projection nor truncation may be assumed for an individual source;
the two exact signed identities below remove the antisymmetric part.
Every variable in this lemma is a real observable, not a certificate. -/
theorem cancel {t d p b x massPlus massMinus defectPlus defectMinus
 nlPlus nlMinus coef pole target:ℝ}
 (hp:t=d+x-nlPlus) (hm:t=d+x-nlMinus)
 (phys:2*x=massPlus+massMinus+coef*(defectPlus+defectMinus)+2*b+nlPlus+nlMinus)
 (massP:d+massPlus=p) (massM:d+massMinus=p)
 (joint:coef*(defectPlus+defectMinus)=2*coef*pole)
 (nom:p+b+coef*pole=target):t=target:=by
 linarith only[hp,hm,phys,massP,massM,joint,nom]
end SphericalDesigns.Construction.Latitude.ProjectedAlgebra

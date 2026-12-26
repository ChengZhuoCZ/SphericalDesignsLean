import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! Angles used on an arbitrary regular polygon, including the 954 construction. -/
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real
noncomputable section

def polygonAngle(N:ℕ)(phase:ℝ)(i:Fin N):ℝ:=2*π*(i.val+phase)/N
def anchorAngle(N:ℕ)(s:ℝ):ℝ:=2*π*s/N

end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert

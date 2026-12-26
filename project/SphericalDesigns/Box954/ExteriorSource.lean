import SphericalDesigns.Box954.MotionAction
import SphericalDesigns.Box954.MirrorReadout
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite
open Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
variable(P:(j:Fin 504)→AtSite j)
def exteriorNL(i:Node):ℝ:=sgn i*(actualNL P (sector i) (negbin i)).re
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.AtSite

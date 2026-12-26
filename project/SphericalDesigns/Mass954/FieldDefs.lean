import SphericalDesigns.SourceSolve954.DefectDefs
import SphericalDesigns.Mass954.FullForcing
import SphericalDesigns.Mass954.Secular
import SphericalDesigns.SourceSolve954.MirroredBody
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real Complex BoxFFT Kernel Kernel.Characteristic Kernel.Characteristic.Wide Kernel.Characteristic.Direct954 SourceSolve Full EndpointMatrix
noncomputable section
def dfield(s:Bool)(j:PhysicalSite):ℂ:=Operator.sourcePeriod (defectCoeff s) 1009 j
def secField(s:Bool)(j:PhysicalSite):ℝ:=
 if s then PolarGrid.xStar 954 (PolarGrid.winH 954 1009) (1/954)*Real.cos ((4*(j.val:ℝ)+3)*α) else 0
def basicField(s:Bool)(j:PhysicalSite)(u v:Node→ℝ):ℝ:=
 (trueMass s j+body s j u).re + (dfield s j+body s j v).re +
 poleSign s*(dfield s (reflSite j)+body s (reflSite j) v).re +secField s j
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954

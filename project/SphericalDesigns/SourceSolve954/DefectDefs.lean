import SphericalDesigns.SourceSolve954.Approx
import SphericalDesigns.PolarFFT954.Trace
import SphericalDesigns.PolarProfileTail
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Full BoxFFT BoxFFT.Polar954FFT PolarSinc
noncomputable section
def defectCoeff (c:Bool):ℤ→ℂ:=Operator.physCoeff (Polar954FFT.f c)
def wrappedDefect(i:Node):ℝ:=sgn i*(Operator.sourcePeriod (defectCoeff (sector i)) 1009 (negbin i)).re
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve

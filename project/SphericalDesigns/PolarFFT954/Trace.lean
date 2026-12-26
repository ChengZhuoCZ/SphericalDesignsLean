import SphericalDesigns.PolarExactBlending
import SphericalDesigns.PolarSmoothClip
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
open Real Complex Latitude.Kernel PolarSinc
noncomputable section
def f(s:Bool):ℝ→ℂ:=clippedTrace (tPair s)
end
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

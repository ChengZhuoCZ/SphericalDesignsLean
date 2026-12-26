import SphericalDesigns.PolarFFT954.Inputs
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem input16:∀j:Fin 32,ok (512+j.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

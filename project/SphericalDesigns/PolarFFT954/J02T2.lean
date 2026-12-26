import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z02
import SphericalDesigns.PolarFFT954.Z03
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B2T8:∀x:Fin 64,Packed.check 2 zT02 zT03 (512+x.val)=true:=by decide +kernel
theorem B2T9:∀x:Fin 64,Packed.check 2 zT02 zT03 (576+x.val)=true:=by decide +kernel
theorem B2T10:∀x:Fin 64,Packed.check 2 zT02 zT03 (640+x.val)=true:=by decide +kernel
theorem B2T11:∀x:Fin 64,Packed.check 2 zT02 zT03 (704+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

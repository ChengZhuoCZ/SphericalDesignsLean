import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z02
import SphericalDesigns.PolarFFT954.Z03
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B2T4:∀x:Fin 64,Packed.check 2 zT02 zT03 (256+x.val)=true:=by decide +kernel
theorem B2T5:∀x:Fin 64,Packed.check 2 zT02 zT03 (320+x.val)=true:=by decide +kernel
theorem B2T6:∀x:Fin 64,Packed.check 2 zT02 zT03 (384+x.val)=true:=by decide +kernel
theorem B2T7:∀x:Fin 64,Packed.check 2 zT02 zT03 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

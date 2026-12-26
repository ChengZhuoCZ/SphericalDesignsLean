import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z01
import SphericalDesigns.PolarFFT954.Z02
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B1F4:∀x:Fin 64,Packed.check 1 zF01 zF02 (256+x.val)=true:=by decide +kernel
theorem B1F5:∀x:Fin 64,Packed.check 1 zF01 zF02 (320+x.val)=true:=by decide +kernel
theorem B1F6:∀x:Fin 64,Packed.check 1 zF01 zF02 (384+x.val)=true:=by decide +kernel
theorem B1F7:∀x:Fin 64,Packed.check 1 zF01 zF02 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

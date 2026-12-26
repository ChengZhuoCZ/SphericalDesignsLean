import SphericalDesigns.PackedGroups
import SphericalDesigns.PolarFFT954.Z09
import SphericalDesigns.PolarFFT954.Z10
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem B9F4:∀x:Fin 64,Packed.check 9 zF09 zF10 (256+x.val)=true:=by decide +kernel
theorem B9F5:∀x:Fin 64,Packed.check 9 zF09 zF10 (320+x.val)=true:=by decide +kernel
theorem B9F6:∀x:Fin 64,Packed.check 9 zF09 zF10 (384+x.val)=true:=by decide +kernel
theorem B9F7:∀x:Fin 64,Packed.check 9 zF09 zF10 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Polar954FFT

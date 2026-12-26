import SphericalDesigns.Source954.Z05
import SphericalDesigns.Source954.Z06
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T05p12:∀x:Fin 64,Packed.check 5 zT05 zT06 (768+x.val)=true:=by decide +kernel
theorem butterfly_T05p13:∀x:Fin 64,Packed.check 5 zT05 zT06 (832+x.val)=true:=by decide +kernel
theorem butterfly_T05p14:∀x:Fin 64,Packed.check 5 zT05 zT06 (896+x.val)=true:=by decide +kernel
theorem butterfly_T05p15:∀x:Fin 64,Packed.check 5 zT05 zT06 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

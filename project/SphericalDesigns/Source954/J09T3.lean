import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T09p12:∀x:Fin 64,Packed.check 9 zT09 zT10 (768+x.val)=true:=by decide +kernel
theorem butterfly_T09p13:∀x:Fin 64,Packed.check 9 zT09 zT10 (832+x.val)=true:=by decide +kernel
theorem butterfly_T09p14:∀x:Fin 64,Packed.check 9 zT09 zT10 (896+x.val)=true:=by decide +kernel
theorem butterfly_T09p15:∀x:Fin 64,Packed.check 9 zT09 zT10 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

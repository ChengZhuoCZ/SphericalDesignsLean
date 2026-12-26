import SphericalDesigns.Source954.Z08
import SphericalDesigns.Source954.Z09
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T08p12:∀x:Fin 64,Packed.check 8 zT08 zT09 (768+x.val)=true:=by decide +kernel
theorem butterfly_T08p13:∀x:Fin 64,Packed.check 8 zT08 zT09 (832+x.val)=true:=by decide +kernel
theorem butterfly_T08p14:∀x:Fin 64,Packed.check 8 zT08 zT09 (896+x.val)=true:=by decide +kernel
theorem butterfly_T08p15:∀x:Fin 64,Packed.check 8 zT08 zT09 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

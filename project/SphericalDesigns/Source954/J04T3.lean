import SphericalDesigns.Source954.Z04
import SphericalDesigns.Source954.Z05
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T04p12:∀x:Fin 64,Packed.check 4 zT04 zT05 (768+x.val)=true:=by decide +kernel
theorem butterfly_T04p13:∀x:Fin 64,Packed.check 4 zT04 zT05 (832+x.val)=true:=by decide +kernel
theorem butterfly_T04p14:∀x:Fin 64,Packed.check 4 zT04 zT05 (896+x.val)=true:=by decide +kernel
theorem butterfly_T04p15:∀x:Fin 64,Packed.check 4 zT04 zT05 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

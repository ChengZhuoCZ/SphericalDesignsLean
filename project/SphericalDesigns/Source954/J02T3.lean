import SphericalDesigns.Source954.Z02
import SphericalDesigns.Source954.Z03
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T02p12:∀x:Fin 64,Packed.check 2 zT02 zT03 (768+x.val)=true:=by decide +kernel
theorem butterfly_T02p13:∀x:Fin 64,Packed.check 2 zT02 zT03 (832+x.val)=true:=by decide +kernel
theorem butterfly_T02p14:∀x:Fin 64,Packed.check 2 zT02 zT03 (896+x.val)=true:=by decide +kernel
theorem butterfly_T02p15:∀x:Fin 64,Packed.check 2 zT02 zT03 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

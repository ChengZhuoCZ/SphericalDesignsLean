import SphericalDesigns.Source954.Z07
import SphericalDesigns.Source954.Z08
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F07p12:∀x:Fin 64,Packed.check 7 zF07 zF08 (768+x.val)=true:=by decide +kernel
theorem butterfly_F07p13:∀x:Fin 64,Packed.check 7 zF07 zF08 (832+x.val)=true:=by decide +kernel
theorem butterfly_F07p14:∀x:Fin 64,Packed.check 7 zF07 zF08 (896+x.val)=true:=by decide +kernel
theorem butterfly_F07p15:∀x:Fin 64,Packed.check 7 zF07 zF08 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

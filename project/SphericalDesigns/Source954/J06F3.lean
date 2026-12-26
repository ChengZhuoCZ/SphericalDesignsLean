import SphericalDesigns.Source954.Z06
import SphericalDesigns.Source954.Z07
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F06p12:∀x:Fin 64,Packed.check 6 zF06 zF07 (768+x.val)=true:=by decide +kernel
theorem butterfly_F06p13:∀x:Fin 64,Packed.check 6 zF06 zF07 (832+x.val)=true:=by decide +kernel
theorem butterfly_F06p14:∀x:Fin 64,Packed.check 6 zF06 zF07 (896+x.val)=true:=by decide +kernel
theorem butterfly_F06p15:∀x:Fin 64,Packed.check 6 zF06 zF07 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

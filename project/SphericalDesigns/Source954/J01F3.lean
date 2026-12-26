import SphericalDesigns.Source954.Z01
import SphericalDesigns.Source954.Z02
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F01p12:∀x:Fin 64,Packed.check 1 zF01 zF02 (768+x.val)=true:=by decide +kernel
theorem butterfly_F01p13:∀x:Fin 64,Packed.check 1 zF01 zF02 (832+x.val)=true:=by decide +kernel
theorem butterfly_F01p14:∀x:Fin 64,Packed.check 1 zF01 zF02 (896+x.val)=true:=by decide +kernel
theorem butterfly_F01p15:∀x:Fin 64,Packed.check 1 zF01 zF02 (960+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

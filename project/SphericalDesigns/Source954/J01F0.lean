import SphericalDesigns.Source954.Z01
import SphericalDesigns.Source954.Z02
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F01p0:∀x:Fin 64,Packed.check 1 zF01 zF02 (0+x.val)=true:=by decide +kernel
theorem butterfly_F01p1:∀x:Fin 64,Packed.check 1 zF01 zF02 (64+x.val)=true:=by decide +kernel
theorem butterfly_F01p2:∀x:Fin 64,Packed.check 1 zF01 zF02 (128+x.val)=true:=by decide +kernel
theorem butterfly_F01p3:∀x:Fin 64,Packed.check 1 zF01 zF02 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

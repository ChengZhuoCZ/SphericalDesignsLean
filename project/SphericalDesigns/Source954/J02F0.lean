import SphericalDesigns.Source954.Z02
import SphericalDesigns.Source954.Z03
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F02p0:∀x:Fin 64,Packed.check 2 zF02 zF03 (0+x.val)=true:=by decide +kernel
theorem butterfly_F02p1:∀x:Fin 64,Packed.check 2 zF02 zF03 (64+x.val)=true:=by decide +kernel
theorem butterfly_F02p2:∀x:Fin 64,Packed.check 2 zF02 zF03 (128+x.val)=true:=by decide +kernel
theorem butterfly_F02p3:∀x:Fin 64,Packed.check 2 zF02 zF03 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

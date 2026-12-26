import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F09p0:∀x:Fin 64,Packed.check 9 zF09 zF10 (0+x.val)=true:=by decide +kernel
theorem butterfly_F09p1:∀x:Fin 64,Packed.check 9 zF09 zF10 (64+x.val)=true:=by decide +kernel
theorem butterfly_F09p2:∀x:Fin 64,Packed.check 9 zF09 zF10 (128+x.val)=true:=by decide +kernel
theorem butterfly_F09p3:∀x:Fin 64,Packed.check 9 zF09 zF10 (192+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

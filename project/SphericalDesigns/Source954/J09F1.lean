import SphericalDesigns.Source954.Z09
import SphericalDesigns.Source954.Z10
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F09p4:∀x:Fin 64,Packed.check 9 zF09 zF10 (256+x.val)=true:=by decide +kernel
theorem butterfly_F09p5:∀x:Fin 64,Packed.check 9 zF09 zF10 (320+x.val)=true:=by decide +kernel
theorem butterfly_F09p6:∀x:Fin 64,Packed.check 9 zF09 zF10 (384+x.val)=true:=by decide +kernel
theorem butterfly_F09p7:∀x:Fin 64,Packed.check 9 zF09 zF10 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

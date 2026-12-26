import SphericalDesigns.Source954.Z08
import SphericalDesigns.Source954.Z09
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F08p4:∀x:Fin 64,Packed.check 8 zF08 zF09 (256+x.val)=true:=by decide +kernel
theorem butterfly_F08p5:∀x:Fin 64,Packed.check 8 zF08 zF09 (320+x.val)=true:=by decide +kernel
theorem butterfly_F08p6:∀x:Fin 64,Packed.check 8 zF08 zF09 (384+x.val)=true:=by decide +kernel
theorem butterfly_F08p7:∀x:Fin 64,Packed.check 8 zF08 zF09 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

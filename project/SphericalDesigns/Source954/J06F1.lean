import SphericalDesigns.Source954.Z06
import SphericalDesigns.Source954.Z07
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F06p4:∀x:Fin 64,Packed.check 6 zF06 zF07 (256+x.val)=true:=by decide +kernel
theorem butterfly_F06p5:∀x:Fin 64,Packed.check 6 zF06 zF07 (320+x.val)=true:=by decide +kernel
theorem butterfly_F06p6:∀x:Fin 64,Packed.check 6 zF06 zF07 (384+x.val)=true:=by decide +kernel
theorem butterfly_F06p7:∀x:Fin 64,Packed.check 6 zF06 zF07 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

import SphericalDesigns.Source954.Z01
import SphericalDesigns.Source954.Z02
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_F01p4:∀x:Fin 64,Packed.check 1 zF01 zF02 (256+x.val)=true:=by decide +kernel
theorem butterfly_F01p5:∀x:Fin 64,Packed.check 1 zF01 zF02 (320+x.val)=true:=by decide +kernel
theorem butterfly_F01p6:∀x:Fin 64,Packed.check 1 zF01 zF02 (384+x.val)=true:=by decide +kernel
theorem butterfly_F01p7:∀x:Fin 64,Packed.check 1 zF01 zF02 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

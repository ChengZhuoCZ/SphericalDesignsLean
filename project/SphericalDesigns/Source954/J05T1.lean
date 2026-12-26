import SphericalDesigns.Source954.Z05
import SphericalDesigns.Source954.Z06
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T05p4:∀x:Fin 64,Packed.check 5 zT05 zT06 (256+x.val)=true:=by decide +kernel
theorem butterfly_T05p5:∀x:Fin 64,Packed.check 5 zT05 zT06 (320+x.val)=true:=by decide +kernel
theorem butterfly_T05p6:∀x:Fin 64,Packed.check 5 zT05 zT06 (384+x.val)=true:=by decide +kernel
theorem butterfly_T05p7:∀x:Fin 64,Packed.check 5 zT05 zT06 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

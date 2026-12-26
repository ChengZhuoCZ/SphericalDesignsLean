import SphericalDesigns.Source954.Z02
import SphericalDesigns.Source954.Z03
import SphericalDesigns.PackedGroups
namespace SphericalDesigns.Construction.BoxFFT.Mass954
set_option maxHeartbeats 0
set_option maxRecDepth 262144
theorem butterfly_T02p4:∀x:Fin 64,Packed.check 2 zT02 zT03 (256+x.val)=true:=by decide +kernel
theorem butterfly_T02p5:∀x:Fin 64,Packed.check 2 zT02 zT03 (320+x.val)=true:=by decide +kernel
theorem butterfly_T02p6:∀x:Fin 64,Packed.check 2 zT02 zT03 (384+x.val)=true:=by decide +kernel
theorem butterfly_T02p7:∀x:Fin 64,Packed.check 2 zT02 zT03 (448+x.val)=true:=by decide +kernel
end SphericalDesigns.Construction.BoxFFT.Mass954

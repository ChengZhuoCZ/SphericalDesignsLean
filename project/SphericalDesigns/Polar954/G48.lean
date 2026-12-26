import SphericalDesigns.Polar954Seed
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
open BoxFFT
set_option maxHeartbeats 5000000
set_option maxRecDepth 65536
set_option exponentiation.threshold 1024
def rows48:Array (ℤ×ℤ):=#[(319598507446,319598507446)]
theorem good48:∀j:Fin 1,valid (1536+j.val) rows48[j.val]! = true:=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954

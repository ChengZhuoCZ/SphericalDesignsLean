import SphericalDesigns.Mass954.FastIn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0
def vvR16: Int := 0x0
theorem bbR16:(scan B (fun k=>ig (512+k)) 32).1=vvR16:=by decide +kernel
def vvF16: Int := 0x0
theorem bbF16:(scan B (fun k=>(kd false) (512+k)) 32).1=vvF16:=by decide +kernel
def vvT16: Int := 0x0
theorem bbT16:(scan B (fun k=>(kd true) (512+k)) 32).1=vvT16:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast

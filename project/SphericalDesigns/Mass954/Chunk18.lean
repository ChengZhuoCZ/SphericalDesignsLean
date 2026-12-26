import SphericalDesigns.Mass954.FastIn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0
def vvR18: Int := 0x0
theorem bbR18:(scan B (fun k=>ig (576+k)) 32).1=vvR18:=by decide +kernel
def vvF18: Int := 0x0
theorem bbF18:(scan B (fun k=>(kd false) (576+k)) 32).1=vvF18:=by decide +kernel
def vvT18: Int := 0x0
theorem bbT18:(scan B (fun k=>(kd true) (576+k)) 32).1=vvT18:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast

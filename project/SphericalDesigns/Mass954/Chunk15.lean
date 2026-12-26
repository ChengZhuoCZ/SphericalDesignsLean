import SphericalDesigns.Mass954.FastIn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast
set_option maxRecDepth 131072
set_option maxHeartbeats 0
def vvR15: Int := 0xdf862d10000000000000000004267efc000000000000000000061a19757fffffffffffffffffff4530f88ffffffffffffffffffe8c059eb0000000000000000003eb7e0250000000000000000000792746c0000000000000000003174ca1a00000000000000000044d86a600000000000000000004162051500000000000000000026abdd9dfffffffffffffffffff445cbf100000000000000000020ead1afffffffffffffffffffbdaacb62ffffffffffffffffffb8617dc7ffffffffffffffffff993f8b40ffffffffffffffffffd6d65958ffffffffffffffffff820c2e66ffffffffffffffffff88933f47ffffffffffffffffff7272a536ffffffffffffffffff3edcafbbffffffffffffffffffdb647ab5ffffffffffffffffffe186e483
theorem bbR15:(scan B (fun k=>ig (480+k)) 32).1=vvR15:=by decide +kernel
def vvF15: Int := 0x0
theorem bbF15:(scan B (fun k=>(kd false) (480+k)) 32).1=vvF15:=by decide +kernel
def vvT15: Int := 0x0
theorem bbT15:(scan B (fun k=>(kd true) (480+k)) 32).1=vvT15:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Fast

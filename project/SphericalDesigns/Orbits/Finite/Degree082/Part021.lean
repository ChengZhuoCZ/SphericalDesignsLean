import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows308 : Fast.Chunk cfg 308 5 :=
  Fast.Band.valid (r:=4) (k:=25) (s:=1) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 5 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)
theorem rows318 : Fast.Chunk cfg 318 5 :=
  Fast.Band.valid (r:=4) (k:=35) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082

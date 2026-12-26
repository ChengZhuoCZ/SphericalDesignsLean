import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 3 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

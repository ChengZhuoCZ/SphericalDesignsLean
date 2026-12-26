import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows230 : Fast.Chunk cfg 230 3 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 3 :=
  Fast.Band.valid (r:=5) (k:=18) (s:=2) (by decide +kernel)
theorem rows236 : Fast.Chunk cfg 236 3 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

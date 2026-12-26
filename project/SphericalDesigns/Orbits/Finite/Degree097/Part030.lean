import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows266 : Fast.Chunk cfg 266 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=2) (by decide +kernel)
theorem rows269 : Fast.Chunk cfg 269 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)
theorem rows272 : Fast.Chunk cfg 272 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

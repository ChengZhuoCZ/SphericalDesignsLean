import SphericalDesigns.Orbits.Finite.Degree094.Inputs

namespace SphericalDesigns.Orbits.Degree094
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 3 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree094

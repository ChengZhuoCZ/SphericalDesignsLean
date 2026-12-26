import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows254 : Fast.Chunk cfg 254 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=2) (by decide +kernel)
theorem rows257 : Fast.Chunk cfg 257 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 3 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

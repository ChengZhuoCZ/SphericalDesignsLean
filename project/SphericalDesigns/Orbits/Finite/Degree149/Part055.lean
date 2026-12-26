import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows328 : Fast.Chunk cfg 328 2 :=
  Fast.Band.valid (r:=5) (k:=8) (s:=2) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 2 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=2) (by decide +kernel)
theorem rows332 : Fast.Chunk cfg 332 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149

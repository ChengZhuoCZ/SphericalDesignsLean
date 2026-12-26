import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows209 : Fast.Chunk cfg 209 2 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 2 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 2 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

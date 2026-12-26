import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows209 : Fast.Chunk cfg 209 2 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=1) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 2 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)
theorem rows213 : Fast.Chunk cfg 213 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

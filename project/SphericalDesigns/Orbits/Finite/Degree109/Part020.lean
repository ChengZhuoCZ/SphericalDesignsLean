import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=2) (by decide +kernel)
theorem rows309 : Fast.Chunk cfg 309 5 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109

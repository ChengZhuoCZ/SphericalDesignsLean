import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows224 : Fast.Chunk cfg 224 5 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 5 :=
  Fast.Band.valid (r:=5) (k:=10) (s:=2) (by decide +kernel)
theorem rows234 : Fast.Chunk cfg 234 5 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109

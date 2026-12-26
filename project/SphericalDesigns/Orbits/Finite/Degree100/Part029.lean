import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 3 :=
  Fast.Band.valid (r:=2) (k:=66) (s:=1) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 3 :=
  Fast.Band.valid (r:=2) (k:=69) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 3 :=
  Fast.Band.valid (r:=2) (k:=72) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

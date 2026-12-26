import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 3 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=2) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 3 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=2) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 3 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

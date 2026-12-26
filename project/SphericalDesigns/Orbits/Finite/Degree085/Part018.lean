import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 1 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows258 : Fast.Chunk cfg 258 5 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 5 :=
  Fast.Band.valid (r:=7) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085

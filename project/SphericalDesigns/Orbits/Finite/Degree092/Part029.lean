import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 3 :=
  Fast.Band.valid (r:=3) (k:=3) (s:=1) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 3 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 3 :=
  Fast.Band.valid (r:=3) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

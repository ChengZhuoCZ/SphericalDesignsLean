import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 2 :=
  Fast.Band.valid (r:=3) (k:=28) (s:=2) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 2 :=
  Fast.Band.valid (r:=3) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149

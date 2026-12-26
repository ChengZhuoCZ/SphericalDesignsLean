import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 2 :=
  Fast.Band.valid (r:=3) (k:=96) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows226 : Fast.Chunk cfg 226 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

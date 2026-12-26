import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows257 : Fast.Chunk cfg 257 2 :=
  Fast.Band.valid (r:=3) (k:=108) (s:=2) (by decide +kernel)
theorem rows259 : Fast.Chunk cfg 259 2 :=
  Fast.Band.valid (r:=3) (k:=112) (s:=2) (by decide +kernel)
theorem rows261 : Fast.Chunk cfg 261 2 :=
  Fast.Band.valid (r:=3) (k:=116) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

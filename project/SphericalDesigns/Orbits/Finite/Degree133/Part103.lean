import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows309 : Fast.Chunk cfg 309 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=2) (by decide +kernel)
theorem rows310 : Fast.Chunk cfg 310 1 :=
  Fast.Band.valid (r:=4) (k:=110) (s:=2) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 1 :=
  Fast.Band.valid (r:=4) (k:=112) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

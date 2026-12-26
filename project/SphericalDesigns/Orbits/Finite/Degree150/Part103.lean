import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows309 : Fast.Chunk cfg 309 1 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows310 : Fast.Chunk cfg 310 1 :=
  Fast.Band.valid (r:=2) (k:=19) (s:=1) (by decide +kernel)
theorem rows311 : Fast.Chunk cfg 311 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

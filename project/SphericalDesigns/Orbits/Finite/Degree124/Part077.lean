import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 1 :=
  Fast.Band.valid (r:=1) (k:=107) (s:=1) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 1 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=1) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 1 :=
  Fast.Band.valid (r:=1) (k:=109) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

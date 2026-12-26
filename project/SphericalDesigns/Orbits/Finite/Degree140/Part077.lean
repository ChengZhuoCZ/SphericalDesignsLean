import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows231 : Fast.Chunk cfg 231 1 :=
  Fast.Band.valid (r:=1) (k:=91) (s:=1) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 1 :=
  Fast.Band.valid (r:=1) (k:=92) (s:=1) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 1 :=
  Fast.Band.valid (r:=1) (k:=93) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

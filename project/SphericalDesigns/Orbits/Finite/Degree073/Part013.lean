import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows246 : Fast.Chunk cfg 246 7 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=2) (by decide +kernel)
theorem rows253 : Fast.Chunk cfg 253 7 :=
  Fast.Band.valid (r:=8) (k:=28) (s:=2) (by decide +kernel)
theorem rows260 : Fast.Chunk cfg 260 7 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

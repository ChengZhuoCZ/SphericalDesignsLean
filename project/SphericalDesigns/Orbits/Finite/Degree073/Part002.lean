import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 7 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)
theorem rows43 : Fast.Chunk cfg 43 7 :=
  Fast.Band.valid (r:=1) (k:=14) (s:=2) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 7 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

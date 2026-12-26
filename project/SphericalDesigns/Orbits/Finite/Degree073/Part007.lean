import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows135 : Fast.Chunk cfg 135 7 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 7 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=2) (by decide +kernel)
theorem rows149 : Fast.Chunk cfg 149 7 :=
  Fast.Band.valid (r:=4) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

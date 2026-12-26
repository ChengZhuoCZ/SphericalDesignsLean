import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 7 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows7 : Fast.Chunk cfg 7 7 :=
  Fast.Band.valid (r:=0) (k:=16) (s:=2) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 7 :=
  Fast.Band.valid (r:=0) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

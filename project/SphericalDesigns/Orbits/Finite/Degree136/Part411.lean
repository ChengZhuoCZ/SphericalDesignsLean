import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1233 : Fast.Chunk cfg 1233 1 :=
  Fast.Band.valid (r:=16) (k:=2) (s:=1) (by decide +kernel)
theorem rows1234 : Fast.Chunk cfg 1234 1 :=
  Fast.Band.valid (r:=16) (k:=3) (s:=1) (by decide +kernel)
theorem rows1235 : Fast.Chunk cfg 1235 1 :=
  Fast.Band.valid (r:=16) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

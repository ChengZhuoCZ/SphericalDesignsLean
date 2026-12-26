import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows12 : Fast.Chunk cfg 12 1 :=
  Fast.Band.valid (r:=0) (k:=13) (s:=1) (by decide +kernel)
theorem rows13 : Fast.Chunk cfg 13 1 :=
  Fast.Band.valid (r:=0) (k:=14) (s:=1) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 1 :=
  Fast.Band.valid (r:=0) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

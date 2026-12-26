import SphericalDesigns.Orbits.Finite.Degree113.Inputs

namespace SphericalDesigns.Orbits.Degree113
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows206 : Fast.Chunk cfg 206 3 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 3 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 3 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree113

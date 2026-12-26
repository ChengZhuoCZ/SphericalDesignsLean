import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows279 : Fast.Chunk cfg 279 4 :=
  Fast.Band.valid (r:=3) (k:=55) (s:=1) (by decide +kernel)
theorem rows283 : Fast.Chunk cfg 283 5 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows288 : Fast.Chunk cfg 288 5 :=
  Fast.Band.valid (r:=4) (k:=5) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082

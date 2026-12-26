import SphericalDesigns.Orbits.Finite.Degree079.Inputs

namespace SphericalDesigns.Orbits.Degree079
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 14 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows14 : Fast.Chunk cfg 14 14 :=
  Fast.Band.valid (r:=0) (k:=30) (s:=2) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 11 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree079

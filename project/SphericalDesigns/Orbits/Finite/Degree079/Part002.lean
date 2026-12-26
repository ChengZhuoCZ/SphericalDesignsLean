import SphericalDesigns.Orbits.Finite.Degree079.Inputs

namespace SphericalDesigns.Orbits.Degree079
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows74 : Fast.Chunk cfg 74 14 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows88 : Fast.Chunk cfg 88 14 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows102 : Fast.Chunk cfg 102 2 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree079

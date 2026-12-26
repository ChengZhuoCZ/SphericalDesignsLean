import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 2 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 2 :=
  Fast.Band.valid (r:=1) (k:=48) (s:=2) (by decide +kernel)
theorem rows93 : Fast.Chunk cfg 93 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

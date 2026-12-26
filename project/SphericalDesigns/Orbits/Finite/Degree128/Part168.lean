import SphericalDesigns.Orbits.Finite.Degree128.Inputs

namespace SphericalDesigns.Orbits.Degree128
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows504 : Fast.Chunk cfg 504 1 :=
  Fast.Band.valid (r:=4) (k:=49) (s:=1) (by decide +kernel)
theorem rows505 : Fast.Chunk cfg 505 1 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=1) (by decide +kernel)
theorem rows506 : Fast.Chunk cfg 506 1 :=
  Fast.Band.valid (r:=4) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree128

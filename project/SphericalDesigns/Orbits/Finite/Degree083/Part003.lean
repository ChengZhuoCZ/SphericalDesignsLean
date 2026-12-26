import SphericalDesigns.Orbits.Finite.Degree083.Inputs

namespace SphericalDesigns.Orbits.Degree083
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows79 : Fast.Chunk cfg 79 10 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows89 : Fast.Chunk cfg 89 10 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 10 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree083

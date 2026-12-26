import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows298 : Fast.Chunk cfg 298 2 :=
  Fast.Band.valid (r:=3) (k:=8) (s:=1) (by decide +kernel)
theorem rows300 : Fast.Chunk cfg 300 2 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 2 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

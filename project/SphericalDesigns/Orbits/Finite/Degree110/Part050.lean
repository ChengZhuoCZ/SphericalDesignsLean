import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 2 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 1 :=
  Fast.Band.valid (r:=2) (k:=90) (s:=1) (by decide +kernel)
theorem rows302 : Fast.Chunk cfg 302 2 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

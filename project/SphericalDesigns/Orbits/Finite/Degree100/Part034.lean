import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=3) (k:=30) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=3) (k:=33) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

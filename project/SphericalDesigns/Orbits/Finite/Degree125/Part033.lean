import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows197 : Fast.Chunk cfg 197 2 :=
  Fast.Band.valid (r:=3) (k:=36) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 2 :=
  Fast.Band.valid (r:=3) (k:=40) (s:=2) (by decide +kernel)
theorem rows201 : Fast.Chunk cfg 201 2 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

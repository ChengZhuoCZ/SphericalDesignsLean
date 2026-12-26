import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows221 : Fast.Chunk cfg 221 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=2) (k:=33) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 3 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

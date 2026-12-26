import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=1) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 2 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows231 : Fast.Chunk cfg 231 2 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

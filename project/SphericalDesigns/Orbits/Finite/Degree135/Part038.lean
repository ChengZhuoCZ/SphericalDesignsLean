import SphericalDesigns.Orbits.Finite.Degree135.Inputs

namespace SphericalDesigns.Orbits.Degree135
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows227 : Fast.Chunk cfg 227 2 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows229 : Fast.Chunk cfg 229 2 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=2) (by decide +kernel)
theorem rows231 : Fast.Chunk cfg 231 2 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree135

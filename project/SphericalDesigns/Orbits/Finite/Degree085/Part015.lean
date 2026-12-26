import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows214 : Fast.Chunk cfg 214 5 :=
  Fast.Band.valid (r:=5) (k:=40) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 5 :=
  Fast.Band.valid (r:=5) (k:=50) (s:=2) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 3 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085

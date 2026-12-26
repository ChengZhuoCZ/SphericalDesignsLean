import SphericalDesigns.Orbits.Finite.Degree109.Inputs

namespace SphericalDesigns.Orbits.Degree109
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows209 : Fast.Chunk cfg 209 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows214 : Fast.Chunk cfg 214 5 :=
  Fast.Band.valid (r:=4) (k:=50) (s:=2) (by decide +kernel)
theorem rows219 : Fast.Chunk cfg 219 5 :=
  Fast.Band.valid (r:=4) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree109

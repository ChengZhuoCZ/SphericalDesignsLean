import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 4 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 4 :=
  Fast.Band.valid (r:=4) (k:=32) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 4 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115

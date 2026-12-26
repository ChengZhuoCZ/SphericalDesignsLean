import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows69 : Fast.Chunk cfg 69 4 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=2) (by decide +kernel)
theorem rows73 : Fast.Chunk cfg 73 4 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 4 :=
  Fast.Band.valid (r:=1) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115

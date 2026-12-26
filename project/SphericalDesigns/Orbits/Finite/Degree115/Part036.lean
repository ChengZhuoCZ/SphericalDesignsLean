import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows411 : Fast.Chunk cfg 411 4 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)
theorem rows415 : Fast.Chunk cfg 415 2 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=2) (by decide +kernel)
theorem rows417 : Fast.Chunk cfg 417 4 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115

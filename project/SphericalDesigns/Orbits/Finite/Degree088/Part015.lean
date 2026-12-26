import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 5 :=
  Fast.Band.valid (r:=2) (k:=55) (s:=1) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 5 :=
  Fast.Band.valid (r:=2) (k:=60) (s:=1) (by decide +kernel)
theorem rows232 : Fast.Chunk cfg 232 4 :=
  Fast.Band.valid (r:=2) (k:=65) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

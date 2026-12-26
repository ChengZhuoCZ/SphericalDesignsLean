import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows565 : Fast.Chunk cfg 565 2 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=2) (by decide +kernel)
theorem rows567 : Fast.Chunk cfg 567 2 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows569 : Fast.Chunk cfg 569 2 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

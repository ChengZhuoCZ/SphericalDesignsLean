import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows385 : Fast.Chunk cfg 385 3 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=2) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 3 :=
  Fast.Band.valid (r:=10) (k:=18) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 3 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093

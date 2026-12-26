import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows600 : Fast.Chunk cfg 600 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)
theorem rows602 : Fast.Chunk cfg 602 2 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 2 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

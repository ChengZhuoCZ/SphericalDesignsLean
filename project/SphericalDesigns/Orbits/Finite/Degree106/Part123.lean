import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows729 : Fast.Chunk cfg 729 2 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows731 : Fast.Chunk cfg 731 2 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=1) (by decide +kernel)
theorem rows733 : Fast.Chunk cfg 733 2 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

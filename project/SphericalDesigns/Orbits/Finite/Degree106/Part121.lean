import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows717 : Fast.Chunk cfg 717 2 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows719 : Fast.Chunk cfg 719 2 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)
theorem rows721 : Fast.Chunk cfg 721 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1059 : Fast.Chunk cfg 1059 1 :=
  Fast.Band.valid (r:=24) (k:=8) (s:=2) (by decide +kernel)
theorem rows1060 : Fast.Chunk cfg 1060 1 :=
  Fast.Band.valid (r:=24) (k:=10) (s:=2) (by decide +kernel)
theorem rows1061 : Fast.Chunk cfg 1061 1 :=
  Fast.Band.valid (r:=24) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

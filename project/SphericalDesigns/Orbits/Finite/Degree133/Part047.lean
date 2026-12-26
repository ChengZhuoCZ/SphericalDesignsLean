import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows141 : Fast.Chunk cfg 141 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=2) (by decide +kernel)
theorem rows142 : Fast.Chunk cfg 142 1 :=
  Fast.Band.valid (r:=2) (k:=22) (s:=2) (by decide +kernel)
theorem rows143 : Fast.Chunk cfg 143 1 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

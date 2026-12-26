import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1071 : Fast.Chunk cfg 1071 1 :=
  Fast.Band.valid (r:=24) (k:=32) (s:=2) (by decide +kernel)
theorem rows1072 : Fast.Chunk cfg 1072 1 :=
  Fast.Band.valid (r:=24) (k:=34) (s:=2) (by decide +kernel)
theorem rows1073 : Fast.Chunk cfg 1073 1 :=
  Fast.Band.valid (r:=24) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

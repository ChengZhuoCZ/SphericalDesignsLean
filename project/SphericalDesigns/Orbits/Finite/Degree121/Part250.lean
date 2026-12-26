import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows750 : Fast.Chunk cfg 750 1 :=
  Fast.Band.valid (r:=16) (k:=30) (s:=2) (by decide +kernel)
theorem rows751 : Fast.Chunk cfg 751 1 :=
  Fast.Band.valid (r:=16) (k:=32) (s:=2) (by decide +kernel)
theorem rows752 : Fast.Chunk cfg 752 1 :=
  Fast.Band.valid (r:=16) (k:=34) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

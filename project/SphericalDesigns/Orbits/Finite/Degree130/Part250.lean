import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows750 : Fast.Chunk cfg 750 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)
theorem rows751 : Fast.Chunk cfg 751 1 :=
  Fast.Band.valid (r:=7) (k:=45) (s:=1) (by decide +kernel)
theorem rows752 : Fast.Chunk cfg 752 1 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

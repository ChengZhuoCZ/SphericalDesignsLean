import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows750 : Fast.Chunk cfg 750 1 :=
  Fast.Band.valid (r:=6) (k:=55) (s:=1) (by decide +kernel)
theorem rows751 : Fast.Chunk cfg 751 1 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=1) (by decide +kernel)
theorem rows752 : Fast.Chunk cfg 752 1 :=
  Fast.Band.valid (r:=6) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

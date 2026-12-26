import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows750 : Fast.Chunk cfg 750 1 :=
  Fast.Band.valid (r:=6) (k:=67) (s:=1) (by decide +kernel)
theorem rows751 : Fast.Chunk cfg 751 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=1) (by decide +kernel)
theorem rows752 : Fast.Chunk cfg 752 1 :=
  Fast.Band.valid (r:=6) (k:=69) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows133 : Fast.Chunk cfg 133 3 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=2) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 3 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 3 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

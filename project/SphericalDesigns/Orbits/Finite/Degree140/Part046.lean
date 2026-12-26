import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 1 :=
  Fast.Band.valid (r:=0) (k:=139) (s:=1) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 1 :=
  Fast.Band.valid (r:=0) (k:=140) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 1 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140

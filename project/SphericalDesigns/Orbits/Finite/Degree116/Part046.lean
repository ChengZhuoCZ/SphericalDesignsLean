import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 1 :=
  Fast.Band.valid (r:=1) (k:=22) (s:=1) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 1 :=
  Fast.Band.valid (r:=1) (k:=23) (s:=1) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 1 :=
  Fast.Band.valid (r:=1) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

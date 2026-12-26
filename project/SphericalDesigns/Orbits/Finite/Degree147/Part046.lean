import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows138 : Fast.Chunk cfg 138 1 :=
  Fast.Band.valid (r:=1) (k:=130) (s:=2) (by decide +kernel)
theorem rows139 : Fast.Chunk cfg 139 1 :=
  Fast.Band.valid (r:=1) (k:=132) (s:=2) (by decide +kernel)
theorem rows140 : Fast.Chunk cfg 140 1 :=
  Fast.Band.valid (r:=1) (k:=134) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

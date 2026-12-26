import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows688 : Fast.Chunk cfg 688 1 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=1) (by decide +kernel)
theorem rows689 : Fast.Chunk cfg 689 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows691 : Fast.Chunk cfg 691 2 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

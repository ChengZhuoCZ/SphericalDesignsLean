import SphericalDesigns.Orbits.Finite.Degree118.Inputs

namespace SphericalDesigns.Orbits.Degree118
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows724 : Fast.Chunk cfg 724 2 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=1) (by decide +kernel)
theorem rows726 : Fast.Chunk cfg 726 2 :=
  Fast.Band.valid (r:=9) (k:=16) (s:=1) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 2 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree118

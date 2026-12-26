import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows681 : Fast.Chunk cfg 681 1 :=
  Fast.Band.valid (r:=5) (k:=87) (s:=1) (by decide +kernel)
theorem rows682 : Fast.Chunk cfg 682 1 :=
  Fast.Band.valid (r:=5) (k:=88) (s:=1) (by decide +kernel)
theorem rows683 : Fast.Chunk cfg 683 1 :=
  Fast.Band.valid (r:=5) (k:=89) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

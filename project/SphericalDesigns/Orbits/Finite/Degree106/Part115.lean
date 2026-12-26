import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows682 : Fast.Chunk cfg 682 2 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)
theorem rows684 : Fast.Chunk cfg 684 2 :=
  Fast.Band.valid (r:=9) (k:=10) (s:=1) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 2 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

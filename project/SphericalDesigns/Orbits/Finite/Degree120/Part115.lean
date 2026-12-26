import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows684 : Fast.Chunk cfg 684 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 1 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows687 : Fast.Chunk cfg 687 2 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

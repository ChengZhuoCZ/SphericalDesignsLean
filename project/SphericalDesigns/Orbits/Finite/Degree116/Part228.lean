import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows684 : Fast.Chunk cfg 684 1 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)
theorem rows685 : Fast.Chunk cfg 685 1 :=
  Fast.Band.valid (r:=7) (k:=35) (s:=1) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 1 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

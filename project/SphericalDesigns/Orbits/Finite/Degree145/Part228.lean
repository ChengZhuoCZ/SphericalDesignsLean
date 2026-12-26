import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows684 : Fast.Chunk cfg 684 1 :=
  Fast.Band.valid (r:=10) (k:=90) (s:=2) (by decide +kernel)
theorem rows685 : Fast.Chunk cfg 685 1 :=
  Fast.Band.valid (r:=10) (k:=92) (s:=2) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 1 :=
  Fast.Band.valid (r:=10) (k:=94) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

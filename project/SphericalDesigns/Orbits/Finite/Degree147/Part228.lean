import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows684 : Fast.Chunk cfg 684 1 :=
  Fast.Band.valid (r:=14) (k:=26) (s:=2) (by decide +kernel)
theorem rows685 : Fast.Chunk cfg 685 1 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=2) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 1 :=
  Fast.Band.valid (r:=14) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

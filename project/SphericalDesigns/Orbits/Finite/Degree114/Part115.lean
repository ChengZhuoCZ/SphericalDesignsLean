import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows684 : Fast.Chunk cfg 684 2 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=1) (by decide +kernel)
theorem rows686 : Fast.Chunk cfg 686 2 :=
  Fast.Band.valid (r:=7) (k:=50) (s:=1) (by decide +kernel)
theorem rows688 : Fast.Chunk cfg 688 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

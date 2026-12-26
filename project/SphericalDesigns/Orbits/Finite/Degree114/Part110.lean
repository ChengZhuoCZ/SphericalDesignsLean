import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows654 : Fast.Chunk cfg 654 2 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)
theorem rows656 : Fast.Chunk cfg 656 2 :=
  Fast.Band.valid (r:=7) (k:=20) (s:=1) (by decide +kernel)
theorem rows658 : Fast.Chunk cfg 658 2 :=
  Fast.Band.valid (r:=7) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

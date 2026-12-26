import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 2 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)
theorem rows805 : Fast.Chunk cfg 805 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

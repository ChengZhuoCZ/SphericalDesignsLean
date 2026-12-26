import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows830 : Fast.Chunk cfg 830 2 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)
theorem rows832 : Fast.Chunk cfg 832 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows834 : Fast.Chunk cfg 834 2 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

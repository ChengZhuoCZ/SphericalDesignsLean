import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 1 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=1) (by decide +kernel)
theorem rows802 : Fast.Chunk cfg 802 1 :=
  Fast.Band.valid (r:=6) (k:=65) (s:=1) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 1 :=
  Fast.Band.valid (r:=6) (k:=66) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

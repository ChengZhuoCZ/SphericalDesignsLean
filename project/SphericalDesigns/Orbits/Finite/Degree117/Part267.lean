import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 1 :=
  Fast.Band.valid (r:=20) (k:=4) (s:=2) (by decide +kernel)
theorem rows802 : Fast.Chunk cfg 802 1 :=
  Fast.Band.valid (r:=20) (k:=6) (s:=2) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 1 :=
  Fast.Band.valid (r:=20) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

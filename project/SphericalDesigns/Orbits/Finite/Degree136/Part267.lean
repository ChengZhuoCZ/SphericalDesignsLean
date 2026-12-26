import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 1 :=
  Fast.Band.valid (r:=7) (k:=11) (s:=1) (by decide +kernel)
theorem rows802 : Fast.Chunk cfg 802 1 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 1 :=
  Fast.Band.valid (r:=7) (k:=13) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

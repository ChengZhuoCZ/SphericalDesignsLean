import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows802 : Fast.Chunk cfg 802 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

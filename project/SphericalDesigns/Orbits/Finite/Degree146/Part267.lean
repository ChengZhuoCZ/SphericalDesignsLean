import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows801 : Fast.Chunk cfg 801 1 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=1) (by decide +kernel)
theorem rows802 : Fast.Chunk cfg 802 1 :=
  Fast.Band.valid (r:=6) (k:=41) (s:=1) (by decide +kernel)
theorem rows803 : Fast.Chunk cfg 803 1 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

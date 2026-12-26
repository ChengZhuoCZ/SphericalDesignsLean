import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows834 : Fast.Chunk cfg 834 1 :=
  Fast.Band.valid (r:=21) (k:=32) (s:=2) (by decide +kernel)
theorem rows835 : Fast.Chunk cfg 835 1 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)
theorem rows836 : Fast.Chunk cfg 836 1 :=
  Fast.Band.valid (r:=22) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

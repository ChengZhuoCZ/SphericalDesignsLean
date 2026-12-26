import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows693 : Fast.Chunk cfg 693 1 :=
  Fast.Band.valid (r:=15) (k:=38) (s:=2) (by decide +kernel)
theorem rows694 : Fast.Chunk cfg 694 1 :=
  Fast.Band.valid (r:=15) (k:=40) (s:=2) (by decide +kernel)
theorem rows695 : Fast.Chunk cfg 695 1 :=
  Fast.Band.valid (r:=15) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows723 : Fast.Chunk cfg 723 1 :=
  Fast.Band.valid (r:=16) (k:=40) (s:=2) (by decide +kernel)
theorem rows724 : Fast.Chunk cfg 724 1 :=
  Fast.Band.valid (r:=16) (k:=42) (s:=2) (by decide +kernel)
theorem rows725 : Fast.Chunk cfg 725 1 :=
  Fast.Band.valid (r:=16) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

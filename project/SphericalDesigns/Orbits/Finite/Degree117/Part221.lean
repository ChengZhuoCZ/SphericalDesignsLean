import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows663 : Fast.Chunk cfg 663 1 :=
  Fast.Band.valid (r:=14) (k:=40) (s:=2) (by decide +kernel)
theorem rows664 : Fast.Chunk cfg 664 1 :=
  Fast.Band.valid (r:=14) (k:=42) (s:=2) (by decide +kernel)
theorem rows665 : Fast.Chunk cfg 665 1 :=
  Fast.Band.valid (r:=14) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

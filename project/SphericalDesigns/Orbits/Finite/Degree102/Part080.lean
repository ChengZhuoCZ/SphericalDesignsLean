import SphericalDesigns.Orbits.Finite.Degree102.Inputs

namespace SphericalDesigns.Orbits.Degree102
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows476 : Fast.Chunk cfg 476 2 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=1) (by decide +kernel)
theorem rows478 : Fast.Chunk cfg 478 2 :=
  Fast.Band.valid (r:=5) (k:=44) (s:=1) (by decide +kernel)
theorem rows480 : Fast.Chunk cfg 480 2 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree102

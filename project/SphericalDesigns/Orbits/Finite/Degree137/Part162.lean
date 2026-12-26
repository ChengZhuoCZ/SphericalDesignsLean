import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows486 : Fast.Chunk cfg 486 1 :=
  Fast.Band.valid (r:=8) (k:=38) (s:=2) (by decide +kernel)
theorem rows487 : Fast.Chunk cfg 487 1 :=
  Fast.Band.valid (r:=8) (k:=40) (s:=2) (by decide +kernel)
theorem rows488 : Fast.Chunk cfg 488 1 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

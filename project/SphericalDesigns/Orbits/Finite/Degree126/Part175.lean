import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows525 : Fast.Chunk cfg 525 1 :=
  Fast.Band.valid (r:=4) (k:=66) (s:=1) (by decide +kernel)
theorem rows526 : Fast.Chunk cfg 526 1 :=
  Fast.Band.valid (r:=4) (k:=67) (s:=1) (by decide +kernel)
theorem rows527 : Fast.Chunk cfg 527 1 :=
  Fast.Band.valid (r:=4) (k:=68) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

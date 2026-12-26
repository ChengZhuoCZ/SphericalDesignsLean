import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 1 :=
  Fast.Band.valid (r:=4) (k:=6) (s:=1) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 1 :=
  Fast.Band.valid (r:=4) (k:=7) (s:=1) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 1 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

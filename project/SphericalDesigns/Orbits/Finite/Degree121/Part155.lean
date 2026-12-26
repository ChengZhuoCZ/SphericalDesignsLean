import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 1 :=
  Fast.Band.valid (r:=8) (k:=68) (s:=2) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 1 :=
  Fast.Band.valid (r:=8) (k:=70) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 1 :=
  Fast.Band.valid (r:=8) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

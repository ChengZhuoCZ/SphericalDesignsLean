import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 1 :=
  Fast.Band.valid (r:=3) (k:=85) (s:=1) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 1 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=1) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 1 :=
  Fast.Band.valid (r:=3) (k:=87) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

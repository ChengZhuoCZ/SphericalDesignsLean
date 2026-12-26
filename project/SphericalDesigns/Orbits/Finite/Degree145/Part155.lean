import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 1 :=
  Fast.Band.valid (r:=6) (k:=116) (s:=2) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 1 :=
  Fast.Band.valid (r:=6) (k:=118) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 1 :=
  Fast.Band.valid (r:=6) (k:=120) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

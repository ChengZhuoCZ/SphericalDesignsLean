import SphericalDesigns.Orbits.Finite.Degree085.Inputs

namespace SphericalDesigns.Orbits.Degree085
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 5 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 5 :=
  Fast.Band.valid (r:=12) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree085

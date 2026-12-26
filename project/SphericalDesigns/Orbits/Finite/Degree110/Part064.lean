import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows383 : Fast.Chunk cfg 383 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

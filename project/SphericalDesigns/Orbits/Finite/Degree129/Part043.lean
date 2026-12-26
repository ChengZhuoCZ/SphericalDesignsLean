import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows379 : Fast.Chunk cfg 379 3 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 3 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=2) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 3 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129

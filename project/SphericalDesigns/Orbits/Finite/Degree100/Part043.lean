import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows382 : Fast.Chunk cfg 382 3 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)
theorem rows385 : Fast.Chunk cfg 385 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 3 :=
  Fast.Band.valid (r:=4) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

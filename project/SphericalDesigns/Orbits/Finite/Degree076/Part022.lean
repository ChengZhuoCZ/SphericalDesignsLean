import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows376 : Fast.Chunk cfg 376 6 :=
  Fast.Band.valid (r:=7) (k:=6) (s:=1) (by decide +kernel)
theorem rows382 : Fast.Chunk cfg 382 6 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=1) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 3 :=
  Fast.Band.valid (r:=7) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076

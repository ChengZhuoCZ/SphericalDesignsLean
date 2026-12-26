import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows483 : Fast.Chunk cfg 483 3 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows486 : Fast.Chunk cfg 486 3 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows489 : Fast.Chunk cfg 489 3 :=
  Fast.Band.valid (r:=13) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

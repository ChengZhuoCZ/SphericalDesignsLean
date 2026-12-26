import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 1 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

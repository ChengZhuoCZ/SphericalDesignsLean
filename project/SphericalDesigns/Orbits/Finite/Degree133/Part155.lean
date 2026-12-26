import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows465 : Fast.Chunk cfg 465 1 :=
  Fast.Band.valid (r:=7) (k:=78) (s:=2) (by decide +kernel)
theorem rows466 : Fast.Chunk cfg 466 1 :=
  Fast.Band.valid (r:=7) (k:=80) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 1 :=
  Fast.Band.valid (r:=7) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows447 : Fast.Chunk cfg 447 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows448 : Fast.Chunk cfg 448 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 1 :=
  Fast.Band.valid (r:=7) (k:=46) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

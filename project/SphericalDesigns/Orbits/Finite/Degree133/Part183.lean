import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows549 : Fast.Chunk cfg 549 1 :=
  Fast.Band.valid (r:=9) (k:=38) (s:=2) (by decide +kernel)
theorem rows550 : Fast.Chunk cfg 550 1 :=
  Fast.Band.valid (r:=9) (k:=40) (s:=2) (by decide +kernel)
theorem rows551 : Fast.Chunk cfg 551 1 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

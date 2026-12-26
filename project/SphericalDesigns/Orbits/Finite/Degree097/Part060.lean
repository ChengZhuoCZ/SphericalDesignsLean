import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows527 : Fast.Chunk cfg 527 3 :=
  Fast.Band.valid (r:=15) (k:=6) (s:=2) (by decide +kernel)
theorem rows530 : Fast.Chunk cfg 530 3 :=
  Fast.Band.valid (r:=15) (k:=12) (s:=2) (by decide +kernel)
theorem rows533 : Fast.Chunk cfg 533 3 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097

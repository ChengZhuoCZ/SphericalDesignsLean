import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 1 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=2) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=2) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

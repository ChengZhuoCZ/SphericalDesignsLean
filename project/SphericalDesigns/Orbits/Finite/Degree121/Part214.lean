import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 1 :=
  Fast.Band.valid (r:=13) (k:=12) (s:=2) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 1 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=2) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 1 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

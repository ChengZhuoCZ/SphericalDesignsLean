import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 1 :=
  Fast.Band.valid (r:=11) (k:=68) (s:=2) (by decide +kernel)
theorem rows595 : Fast.Chunk cfg 595 1 :=
  Fast.Band.valid (r:=11) (k:=70) (s:=2) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 1 :=
  Fast.Band.valid (r:=11) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

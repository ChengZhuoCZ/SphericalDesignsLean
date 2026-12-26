import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 1 :=
  Fast.Band.valid (r:=4) (k:=71) (s:=1) (by decide +kernel)
theorem rows595 : Fast.Chunk cfg 595 1 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 1 :=
  Fast.Band.valid (r:=4) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

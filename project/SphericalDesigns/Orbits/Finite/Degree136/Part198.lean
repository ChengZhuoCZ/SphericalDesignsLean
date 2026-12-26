import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows594 : Fast.Chunk cfg 594 1 :=
  Fast.Band.valid (r:=4) (k:=95) (s:=1) (by decide +kernel)
theorem rows595 : Fast.Chunk cfg 595 1 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=1) (by decide +kernel)
theorem rows596 : Fast.Chunk cfg 596 1 :=
  Fast.Band.valid (r:=4) (k:=97) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

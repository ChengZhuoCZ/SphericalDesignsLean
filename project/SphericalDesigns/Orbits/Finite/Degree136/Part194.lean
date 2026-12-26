import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 1 :=
  Fast.Band.valid (r:=4) (k:=83) (s:=1) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=4) (k:=84) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 1 :=
  Fast.Band.valid (r:=4) (k:=85) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

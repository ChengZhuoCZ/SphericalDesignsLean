import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 1 :=
  Fast.Band.valid (r:=6) (k:=1) (s:=1) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 1 :=
  Fast.Band.valid (r:=6) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

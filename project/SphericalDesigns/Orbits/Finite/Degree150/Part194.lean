import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows582 : Fast.Chunk cfg 582 1 :=
  Fast.Band.valid (r:=4) (k:=39) (s:=1) (by decide +kernel)
theorem rows583 : Fast.Chunk cfg 583 1 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 1 :=
  Fast.Band.valid (r:=4) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows587 : Fast.Chunk cfg 587 2 :=
  Fast.Band.valid (r:=11) (k:=32) (s:=2) (by decide +kernel)
theorem rows589 : Fast.Chunk cfg 589 2 :=
  Fast.Band.valid (r:=11) (k:=36) (s:=2) (by decide +kernel)
theorem rows591 : Fast.Chunk cfg 591 2 :=
  Fast.Band.valid (r:=11) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

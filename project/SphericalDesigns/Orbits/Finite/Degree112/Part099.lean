import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows589 : Fast.Chunk cfg 589 2 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=1) (by decide +kernel)
theorem rows591 : Fast.Chunk cfg 591 2 :=
  Fast.Band.valid (r:=6) (k:=34) (s:=1) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112

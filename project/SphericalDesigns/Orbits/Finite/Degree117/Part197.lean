import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows591 : Fast.Chunk cfg 591 1 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=2) (by decide +kernel)
theorem rows592 : Fast.Chunk cfg 592 1 :=
  Fast.Band.valid (r:=12) (k:=34) (s:=2) (by decide +kernel)
theorem rows593 : Fast.Chunk cfg 593 1 :=
  Fast.Band.valid (r:=12) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

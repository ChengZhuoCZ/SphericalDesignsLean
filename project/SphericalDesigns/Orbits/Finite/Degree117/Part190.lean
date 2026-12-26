import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows570 : Fast.Chunk cfg 570 1 :=
  Fast.Band.valid (r:=11) (k:=64) (s:=2) (by decide +kernel)
theorem rows571 : Fast.Chunk cfg 571 1 :=
  Fast.Band.valid (r:=11) (k:=66) (s:=2) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 1 :=
  Fast.Band.valid (r:=11) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

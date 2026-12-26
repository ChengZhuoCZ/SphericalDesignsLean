import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows570 : Fast.Chunk cfg 570 1 :=
  Fast.Band.valid (r:=4) (k:=71) (s:=1) (by decide +kernel)
theorem rows571 : Fast.Chunk cfg 571 1 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows572 : Fast.Chunk cfg 572 1 :=
  Fast.Band.valid (r:=4) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

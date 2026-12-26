import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows675 : Fast.Chunk cfg 675 1 :=
  Fast.Band.valid (r:=5) (k:=71) (s:=1) (by decide +kernel)
theorem rows676 : Fast.Chunk cfg 676 1 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=1) (by decide +kernel)
theorem rows677 : Fast.Chunk cfg 677 1 :=
  Fast.Band.valid (r:=5) (k:=73) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

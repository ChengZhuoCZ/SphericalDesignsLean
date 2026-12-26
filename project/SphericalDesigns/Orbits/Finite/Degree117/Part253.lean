import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows759 : Fast.Chunk cfg 759 1 :=
  Fast.Band.valid (r:=18) (k:=8) (s:=2) (by decide +kernel)
theorem rows760 : Fast.Chunk cfg 760 1 :=
  Fast.Band.valid (r:=18) (k:=10) (s:=2) (by decide +kernel)
theorem rows761 : Fast.Chunk cfg 761 1 :=
  Fast.Band.valid (r:=18) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

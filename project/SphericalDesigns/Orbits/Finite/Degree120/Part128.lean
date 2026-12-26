import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows759 : Fast.Chunk cfg 759 2 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=1) (by decide +kernel)
theorem rows761 : Fast.Chunk cfg 761 2 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows763 : Fast.Chunk cfg 763 2 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

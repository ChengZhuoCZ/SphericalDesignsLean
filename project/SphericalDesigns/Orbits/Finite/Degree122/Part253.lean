import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows759 : Fast.Chunk cfg 759 1 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=1) (by decide +kernel)
theorem rows760 : Fast.Chunk cfg 760 1 :=
  Fast.Band.valid (r:=8) (k:=1) (s:=1) (by decide +kernel)
theorem rows761 : Fast.Chunk cfg 761 1 :=
  Fast.Band.valid (r:=8) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122

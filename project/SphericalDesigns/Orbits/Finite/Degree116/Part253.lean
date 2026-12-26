import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows759 : Fast.Chunk cfg 759 1 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=1) (by decide +kernel)
theorem rows760 : Fast.Chunk cfg 760 1 :=
  Fast.Band.valid (r:=8) (k:=49) (s:=1) (by decide +kernel)
theorem rows761 : Fast.Chunk cfg 761 1 :=
  Fast.Band.valid (r:=8) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

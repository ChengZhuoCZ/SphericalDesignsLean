import SphericalDesigns.Orbits.Finite.Degree120.Inputs

namespace SphericalDesigns.Orbits.Degree120
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows771 : Fast.Chunk cfg 771 2 :=
  Fast.Band.valid (r:=10) (k:=12) (s:=1) (by decide +kernel)
theorem rows773 : Fast.Chunk cfg 773 2 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)
theorem rows775 : Fast.Chunk cfg 775 2 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree120

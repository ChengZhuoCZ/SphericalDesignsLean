import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows771 : Fast.Chunk cfg 771 1 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=1) (by decide +kernel)
theorem rows772 : Fast.Chunk cfg 772 1 :=
  Fast.Band.valid (r:=8) (k:=5) (s:=1) (by decide +kernel)
theorem rows773 : Fast.Chunk cfg 773 1 :=
  Fast.Band.valid (r:=8) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

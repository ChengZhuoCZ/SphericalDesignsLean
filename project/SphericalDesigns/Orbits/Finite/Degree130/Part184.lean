import SphericalDesigns.Orbits.Finite.Degree130.Inputs

namespace SphericalDesigns.Orbits.Degree130
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 1 :=
  Fast.Band.valid (r:=4) (k:=89) (s:=1) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=1) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 1 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree130

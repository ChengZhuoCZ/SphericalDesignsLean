import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 1 :=
  Fast.Band.valid (r:=4) (k:=17) (s:=1) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 1 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 1 :=
  Fast.Band.valid (r:=4) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

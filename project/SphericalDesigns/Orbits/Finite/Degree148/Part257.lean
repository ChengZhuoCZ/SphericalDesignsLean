import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows771 : Fast.Chunk cfg 771 1 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=1) (by decide +kernel)
theorem rows772 : Fast.Chunk cfg 772 1 :=
  Fast.Band.valid (r:=6) (k:=29) (s:=1) (by decide +kernel)
theorem rows773 : Fast.Chunk cfg 773 1 :=
  Fast.Band.valid (r:=6) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

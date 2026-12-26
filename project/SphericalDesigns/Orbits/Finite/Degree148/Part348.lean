import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1044 : Fast.Chunk cfg 1044 1 :=
  Fast.Band.valid (r:=10) (k:=5) (s:=1) (by decide +kernel)
theorem rows1045 : Fast.Chunk cfg 1045 1 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows1046 : Fast.Chunk cfg 1046 1 :=
  Fast.Band.valid (r:=10) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

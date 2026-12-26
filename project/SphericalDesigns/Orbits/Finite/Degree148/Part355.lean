import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1065 : Fast.Chunk cfg 1065 1 :=
  Fast.Band.valid (r:=10) (k:=26) (s:=1) (by decide +kernel)
theorem rows1066 : Fast.Chunk cfg 1066 1 :=
  Fast.Band.valid (r:=10) (k:=27) (s:=1) (by decide +kernel)
theorem rows1067 : Fast.Chunk cfg 1067 1 :=
  Fast.Band.valid (r:=10) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

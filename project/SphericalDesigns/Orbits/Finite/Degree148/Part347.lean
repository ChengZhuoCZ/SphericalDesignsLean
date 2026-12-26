import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1041 : Fast.Chunk cfg 1041 1 :=
  Fast.Band.valid (r:=10) (k:=2) (s:=1) (by decide +kernel)
theorem rows1042 : Fast.Chunk cfg 1042 1 :=
  Fast.Band.valid (r:=10) (k:=3) (s:=1) (by decide +kernel)
theorem rows1043 : Fast.Chunk cfg 1043 1 :=
  Fast.Band.valid (r:=10) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

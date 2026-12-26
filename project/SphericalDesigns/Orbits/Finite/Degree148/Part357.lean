import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1071 : Fast.Chunk cfg 1071 1 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=1) (by decide +kernel)
theorem rows1072 : Fast.Chunk cfg 1072 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)
theorem rows1073 : Fast.Chunk cfg 1073 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

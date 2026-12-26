import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows897 : Fast.Chunk cfg 897 1 :=
  Fast.Band.valid (r:=10) (k:=8) (s:=1) (by decide +kernel)
theorem rows898 : Fast.Chunk cfg 898 1 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)
theorem rows899 : Fast.Chunk cfg 899 1 :=
  Fast.Band.valid (r:=10) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

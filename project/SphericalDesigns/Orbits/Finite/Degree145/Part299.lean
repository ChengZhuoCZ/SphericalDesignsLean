import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows897 : Fast.Chunk cfg 897 1 :=
  Fast.Band.valid (r:=15) (k:=26) (s:=2) (by decide +kernel)
theorem rows898 : Fast.Chunk cfg 898 1 :=
  Fast.Band.valid (r:=15) (k:=28) (s:=2) (by decide +kernel)
theorem rows899 : Fast.Chunk cfg 899 1 :=
  Fast.Band.valid (r:=15) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

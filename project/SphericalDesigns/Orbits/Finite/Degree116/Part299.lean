import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows897 : Fast.Chunk cfg 897 1 :=
  Fast.Band.valid (r:=13) (k:=1) (s:=1) (by decide +kernel)
theorem rows898 : Fast.Chunk cfg 898 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows899 : Fast.Chunk cfg 899 1 :=
  Fast.Band.valid (r:=13) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1041 : Fast.Chunk cfg 1041 1 :=
  Fast.Band.valid (r:=10) (k:=32) (s:=1) (by decide +kernel)
theorem rows1042 : Fast.Chunk cfg 1042 1 :=
  Fast.Band.valid (r:=10) (k:=33) (s:=1) (by decide +kernel)
theorem rows1043 : Fast.Chunk cfg 1043 1 :=
  Fast.Band.valid (r:=10) (k:=34) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

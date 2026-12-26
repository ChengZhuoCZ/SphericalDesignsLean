import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1041 : Fast.Chunk cfg 1041 1 :=
  Fast.Band.valid (r:=18) (k:=68) (s:=2) (by decide +kernel)
theorem rows1042 : Fast.Chunk cfg 1042 1 :=
  Fast.Band.valid (r:=18) (k:=70) (s:=2) (by decide +kernel)
theorem rows1043 : Fast.Chunk cfg 1043 1 :=
  Fast.Band.valid (r:=18) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1083 : Fast.Chunk cfg 1083 1 :=
  Fast.Band.valid (r:=10) (k:=14) (s:=1) (by decide +kernel)
theorem rows1084 : Fast.Chunk cfg 1084 1 :=
  Fast.Band.valid (r:=10) (k:=15) (s:=1) (by decide +kernel)
theorem rows1085 : Fast.Chunk cfg 1085 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

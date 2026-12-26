import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1170 : Fast.Chunk cfg 1170 1 :=
  Fast.Band.valid (r:=22) (k:=54) (s:=2) (by decide +kernel)
theorem rows1171 : Fast.Chunk cfg 1171 1 :=
  Fast.Band.valid (r:=22) (k:=56) (s:=2) (by decide +kernel)
theorem rows1172 : Fast.Chunk cfg 1172 1 :=
  Fast.Band.valid (r:=23) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

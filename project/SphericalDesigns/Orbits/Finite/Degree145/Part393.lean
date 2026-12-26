import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1179 : Fast.Chunk cfg 1179 1 :=
  Fast.Band.valid (r:=23) (k:=14) (s:=2) (by decide +kernel)
theorem rows1180 : Fast.Chunk cfg 1180 1 :=
  Fast.Band.valid (r:=23) (k:=16) (s:=2) (by decide +kernel)
theorem rows1181 : Fast.Chunk cfg 1181 1 :=
  Fast.Band.valid (r:=23) (k:=18) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

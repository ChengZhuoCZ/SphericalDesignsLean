import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1143 : Fast.Chunk cfg 1143 1 :=
  Fast.Band.valid (r:=22) (k:=0) (s:=2) (by decide +kernel)
theorem rows1144 : Fast.Chunk cfg 1144 1 :=
  Fast.Band.valid (r:=22) (k:=2) (s:=2) (by decide +kernel)
theorem rows1145 : Fast.Chunk cfg 1145 1 :=
  Fast.Band.valid (r:=22) (k:=4) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

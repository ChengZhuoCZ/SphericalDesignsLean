import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1089 : Fast.Chunk cfg 1089 1 :=
  Fast.Band.valid (r:=20) (k:=20) (s:=2) (by decide +kernel)
theorem rows1090 : Fast.Chunk cfg 1090 1 :=
  Fast.Band.valid (r:=20) (k:=22) (s:=2) (by decide +kernel)
theorem rows1091 : Fast.Chunk cfg 1091 1 :=
  Fast.Band.valid (r:=20) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

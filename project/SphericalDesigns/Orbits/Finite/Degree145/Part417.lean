import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1251 : Fast.Chunk cfg 1251 1 :=
  Fast.Band.valid (r:=26) (k:=8) (s:=2) (by decide +kernel)
theorem rows1252 : Fast.Chunk cfg 1252 1 :=
  Fast.Band.valid (r:=26) (k:=10) (s:=2) (by decide +kernel)
theorem rows1253 : Fast.Chunk cfg 1253 1 :=
  Fast.Band.valid (r:=26) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

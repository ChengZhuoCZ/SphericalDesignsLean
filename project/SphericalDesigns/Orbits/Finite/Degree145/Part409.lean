import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1227 : Fast.Chunk cfg 1227 1 :=
  Fast.Band.valid (r:=25) (k:=6) (s:=2) (by decide +kernel)
theorem rows1228 : Fast.Chunk cfg 1228 1 :=
  Fast.Band.valid (r:=25) (k:=8) (s:=2) (by decide +kernel)
theorem rows1229 : Fast.Chunk cfg 1229 1 :=
  Fast.Band.valid (r:=25) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

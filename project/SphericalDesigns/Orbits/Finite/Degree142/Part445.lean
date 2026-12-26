import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1335 : Fast.Chunk cfg 1335 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=1) (by decide +kernel)
theorem rows1336 : Fast.Chunk cfg 1336 1 :=
  Fast.Band.valid (r:=16) (k:=9) (s:=1) (by decide +kernel)
theorem rows1337 : Fast.Chunk cfg 1337 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

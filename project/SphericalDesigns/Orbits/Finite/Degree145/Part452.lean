import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1356 : Fast.Chunk cfg 1356 1 :=
  Fast.Band.valid (r:=33) (k:=8) (s:=2) (by decide +kernel)
theorem rows1357 : Fast.Chunk cfg 1357 1 :=
  Fast.Band.valid (r:=33) (k:=10) (s:=2) (by decide +kernel)
theorem rows1358 : Fast.Chunk cfg 1358 1 :=
  Fast.Band.valid (r:=33) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

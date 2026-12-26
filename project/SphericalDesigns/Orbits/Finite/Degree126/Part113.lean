import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 1 :=
  Fast.Band.valid (r:=2) (k:=94) (s:=1) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 1 :=
  Fast.Band.valid (r:=2) (k:=95) (s:=1) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 1 :=
  Fast.Band.valid (r:=2) (k:=96) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

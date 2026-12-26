import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1056 : Fast.Chunk cfg 1056 1 :=
  Fast.Band.valid (r:=14) (k:=7) (s:=1) (by decide +kernel)
theorem rows1057 : Fast.Chunk cfg 1057 1 :=
  Fast.Band.valid (r:=14) (k:=8) (s:=1) (by decide +kernel)
theorem rows1058 : Fast.Chunk cfg 1058 1 :=
  Fast.Band.valid (r:=14) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

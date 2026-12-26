import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1398 : Fast.Chunk cfg 1398 1 :=
  Fast.Band.valid (r:=16) (k:=7) (s:=1) (by decide +kernel)
theorem rows1399 : Fast.Chunk cfg 1399 1 :=
  Fast.Band.valid (r:=16) (k:=8) (s:=1) (by decide +kernel)
theorem rows1400 : Fast.Chunk cfg 1400 1 :=
  Fast.Band.valid (r:=16) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

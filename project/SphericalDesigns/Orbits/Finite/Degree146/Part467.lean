import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1401 : Fast.Chunk cfg 1401 1 :=
  Fast.Band.valid (r:=16) (k:=10) (s:=1) (by decide +kernel)
theorem rows1402 : Fast.Chunk cfg 1402 1 :=
  Fast.Band.valid (r:=16) (k:=11) (s:=1) (by decide +kernel)
theorem rows1403 : Fast.Chunk cfg 1403 1 :=
  Fast.Band.valid (r:=16) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

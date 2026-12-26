import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1344 : Fast.Chunk cfg 1344 1 :=
  Fast.Band.valid (r:=14) (k:=15) (s:=1) (by decide +kernel)
theorem rows1345 : Fast.Chunk cfg 1345 1 :=
  Fast.Band.valid (r:=14) (k:=16) (s:=1) (by decide +kernel)
theorem rows1346 : Fast.Chunk cfg 1346 1 :=
  Fast.Band.valid (r:=14) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

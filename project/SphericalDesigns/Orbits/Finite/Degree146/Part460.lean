import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1380 : Fast.Chunk cfg 1380 1 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=1) (by decide +kernel)
theorem rows1381 : Fast.Chunk cfg 1381 1 :=
  Fast.Band.valid (r:=15) (k:=17) (s:=1) (by decide +kernel)
theorem rows1382 : Fast.Chunk cfg 1382 1 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

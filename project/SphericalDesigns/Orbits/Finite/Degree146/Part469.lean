import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1407 : Fast.Chunk cfg 1407 1 :=
  Fast.Band.valid (r:=16) (k:=16) (s:=1) (by decide +kernel)
theorem rows1408 : Fast.Chunk cfg 1408 1 :=
  Fast.Band.valid (r:=16) (k:=17) (s:=1) (by decide +kernel)
theorem rows1409 : Fast.Chunk cfg 1409 1 :=
  Fast.Band.valid (r:=16) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

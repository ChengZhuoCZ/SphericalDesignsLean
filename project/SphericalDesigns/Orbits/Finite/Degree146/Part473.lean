import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1419 : Fast.Chunk cfg 1419 1 :=
  Fast.Band.valid (r:=17) (k:=9) (s:=1) (by decide +kernel)
theorem rows1420 : Fast.Chunk cfg 1420 1 :=
  Fast.Band.valid (r:=17) (k:=10) (s:=1) (by decide +kernel)
theorem rows1421 : Fast.Chunk cfg 1421 1 :=
  Fast.Band.valid (r:=18) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

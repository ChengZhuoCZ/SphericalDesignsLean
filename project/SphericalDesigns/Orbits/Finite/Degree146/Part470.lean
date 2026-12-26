import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1410 : Fast.Chunk cfg 1410 1 :=
  Fast.Band.valid (r:=17) (k:=0) (s:=1) (by decide +kernel)
theorem rows1411 : Fast.Chunk cfg 1411 1 :=
  Fast.Band.valid (r:=17) (k:=1) (s:=1) (by decide +kernel)
theorem rows1412 : Fast.Chunk cfg 1412 1 :=
  Fast.Band.valid (r:=17) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

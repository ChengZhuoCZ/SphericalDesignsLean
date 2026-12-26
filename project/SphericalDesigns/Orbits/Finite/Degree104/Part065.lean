import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows387 : Fast.Chunk cfg 387 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=1) (by decide +kernel)
theorem rows389 : Fast.Chunk cfg 389 2 :=
  Fast.Band.valid (r:=4) (k:=18) (s:=1) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

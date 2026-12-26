import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows389 : Fast.Chunk cfg 389 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)
theorem rows391 : Fast.Chunk cfg 391 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows393 : Fast.Chunk cfg 393 2 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows430 : Fast.Chunk cfg 430 2 :=
  Fast.Band.valid (r:=9) (k:=52) (s:=2) (by decide +kernel)
theorem rows432 : Fast.Chunk cfg 432 2 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=2) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 2 :=
  Fast.Band.valid (r:=9) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

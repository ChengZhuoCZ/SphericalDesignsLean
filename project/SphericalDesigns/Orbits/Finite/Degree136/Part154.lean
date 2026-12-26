import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows462 : Fast.Chunk cfg 462 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=1) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 1 :=
  Fast.Band.valid (r:=3) (k:=77) (s:=1) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

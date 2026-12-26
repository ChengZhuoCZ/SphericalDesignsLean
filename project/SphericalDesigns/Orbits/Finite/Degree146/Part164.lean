import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 1 :=
  Fast.Band.valid (r:=3) (k:=76) (s:=1) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 1 :=
  Fast.Band.valid (r:=3) (k:=77) (s:=1) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 1 :=
  Fast.Band.valid (r:=3) (k:=78) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

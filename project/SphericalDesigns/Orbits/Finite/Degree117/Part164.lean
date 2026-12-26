import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows492 : Fast.Chunk cfg 492 1 :=
  Fast.Band.valid (r:=9) (k:=68) (s:=2) (by decide +kernel)
theorem rows493 : Fast.Chunk cfg 493 1 :=
  Fast.Band.valid (r:=9) (k:=70) (s:=2) (by decide +kernel)
theorem rows494 : Fast.Chunk cfg 494 1 :=
  Fast.Band.valid (r:=9) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

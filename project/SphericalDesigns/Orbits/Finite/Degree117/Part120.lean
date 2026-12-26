import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows360 : Fast.Chunk cfg 360 1 :=
  Fast.Band.valid (r:=6) (k:=74) (s:=2) (by decide +kernel)
theorem rows361 : Fast.Chunk cfg 361 1 :=
  Fast.Band.valid (r:=6) (k:=76) (s:=2) (by decide +kernel)
theorem rows362 : Fast.Chunk cfg 362 1 :=
  Fast.Band.valid (r:=6) (k:=78) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

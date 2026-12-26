import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 1 :=
  Fast.Band.valid (r:=5) (k:=82) (s:=2) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 1 :=
  Fast.Band.valid (r:=5) (k:=84) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 1 :=
  Fast.Band.valid (r:=5) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

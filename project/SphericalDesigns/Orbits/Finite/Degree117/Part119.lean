import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows357 : Fast.Chunk cfg 357 1 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 1 :=
  Fast.Band.valid (r:=6) (k:=70) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 1 :=
  Fast.Band.valid (r:=6) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

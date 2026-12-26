import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows342 : Fast.Chunk cfg 342 1 :=
  Fast.Band.valid (r:=2) (k:=77) (s:=1) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 1 :=
  Fast.Band.valid (r:=2) (k:=78) (s:=1) (by decide +kernel)
theorem rows344 : Fast.Chunk cfg 344 1 :=
  Fast.Band.valid (r:=2) (k:=79) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

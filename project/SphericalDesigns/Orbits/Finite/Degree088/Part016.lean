import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows236 : Fast.Chunk cfg 236 5 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows241 : Fast.Chunk cfg 241 5 :=
  Fast.Band.valid (r:=3) (k:=5) (s:=1) (by decide +kernel)
theorem rows246 : Fast.Chunk cfg 246 5 :=
  Fast.Band.valid (r:=3) (k:=10) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

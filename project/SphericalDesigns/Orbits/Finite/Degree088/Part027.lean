import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows398 : Fast.Chunk cfg 398 5 :=
  Fast.Band.valid (r:=6) (k:=15) (s:=1) (by decide +kernel)
theorem rows403 : Fast.Chunk cfg 403 5 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=1) (by decide +kernel)
theorem rows408 : Fast.Chunk cfg 408 4 :=
  Fast.Band.valid (r:=6) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

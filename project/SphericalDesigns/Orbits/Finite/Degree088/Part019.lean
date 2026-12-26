import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows281 : Fast.Chunk cfg 281 5 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)
theorem rows286 : Fast.Chunk cfg 286 5 :=
  Fast.Band.valid (r:=3) (k:=50) (s:=1) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 4 :=
  Fast.Band.valid (r:=3) (k:=55) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

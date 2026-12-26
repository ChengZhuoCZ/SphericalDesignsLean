import SphericalDesigns.Orbits.Finite.Degree088.Inputs

namespace SphericalDesigns.Orbits.Degree088
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 5 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 5 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows217 : Fast.Chunk cfg 217 5 :=
  Fast.Band.valid (r:=2) (k:=50) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree088

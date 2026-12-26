import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows212 : Fast.Chunk cfg 212 3 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)
theorem rows215 : Fast.Chunk cfg 215 3 :=
  Fast.Band.valid (r:=2) (k:=24) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 3 :=
  Fast.Band.valid (r:=2) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

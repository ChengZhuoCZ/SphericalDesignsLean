import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows210 : Fast.Chunk cfg 210 1 :=
  Fast.Band.valid (r:=2) (k:=134) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 1 :=
  Fast.Band.valid (r:=2) (k:=136) (s:=2) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 1 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

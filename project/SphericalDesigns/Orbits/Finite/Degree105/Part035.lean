import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows207 : Fast.Chunk cfg 207 2 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 2 :=
  Fast.Band.valid (r:=4) (k:=20) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 2 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105

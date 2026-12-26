import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 4 :=
  Fast.Band.valid (r:=4) (k:=8) (s:=2) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 4 :=
  Fast.Band.valid (r:=4) (k:=16) (s:=2) (by decide +kernel)
theorem rows211 : Fast.Chunk cfg 211 4 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111

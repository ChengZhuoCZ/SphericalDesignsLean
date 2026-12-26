import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows203 : Fast.Chunk cfg 203 2 :=
  Fast.Band.valid (r:=2) (k:=2) (s:=1) (by decide +kernel)
theorem rows205 : Fast.Chunk cfg 205 2 :=
  Fast.Band.valid (r:=2) (k:=4) (s:=1) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 2 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

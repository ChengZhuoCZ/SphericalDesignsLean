import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows206 : Fast.Chunk cfg 206 6 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 6 :=
  Fast.Band.valid (r:=3) (k:=6) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 6 :=
  Fast.Band.valid (r:=3) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076

import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows295 : Fast.Chunk cfg 295 6 :=
  Fast.Band.valid (r:=4) (k:=36) (s:=1) (by decide +kernel)
theorem rows301 : Fast.Chunk cfg 301 3 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 6 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076

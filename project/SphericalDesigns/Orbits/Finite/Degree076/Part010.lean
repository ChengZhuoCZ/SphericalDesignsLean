import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows175 : Fast.Chunk cfg 175 6 :=
  Fast.Band.valid (r:=2) (k:=30) (s:=1) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 6 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)
theorem rows187 : Fast.Chunk cfg 187 6 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076

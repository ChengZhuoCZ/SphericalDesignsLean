import SphericalDesigns.Orbits.Finite.Degree091.Inputs

namespace SphericalDesigns.Orbits.Degree091
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows196 : Fast.Chunk cfg 196 7 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=2) (by decide +kernel)
theorem rows203 : Fast.Chunk cfg 203 7 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=2) (by decide +kernel)
theorem rows210 : Fast.Chunk cfg 210 5 :=
  Fast.Band.valid (r:=5) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree091

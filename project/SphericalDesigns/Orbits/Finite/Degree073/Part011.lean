import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows212 : Fast.Chunk cfg 212 4 :=
  Fast.Band.valid (r:=6) (k:=42) (s:=2) (by decide +kernel)
theorem rows216 : Fast.Chunk cfg 216 7 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 7 :=
  Fast.Band.valid (r:=7) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

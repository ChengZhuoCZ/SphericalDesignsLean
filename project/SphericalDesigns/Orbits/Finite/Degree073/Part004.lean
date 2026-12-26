import SphericalDesigns.Orbits.Finite.Degree073.Inputs

namespace SphericalDesigns.Orbits.Degree073
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows78 : Fast.Chunk cfg 78 7 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=2) (by decide +kernel)
theorem rows85 : Fast.Chunk cfg 85 7 :=
  Fast.Band.valid (r:=2) (k:=28) (s:=2) (by decide +kernel)
theorem rows92 : Fast.Chunk cfg 92 7 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree073

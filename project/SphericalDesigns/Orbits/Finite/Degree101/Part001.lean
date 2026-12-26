import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 8 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 8 :=
  Fast.Band.valid (r:=0) (k:=66) (s:=2) (by decide +kernel)
theorem rows40 : Fast.Chunk cfg 40 8 :=
  Fast.Band.valid (r:=0) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101

import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows24 : Fast.Chunk cfg 24 4 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 4 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=2) (by decide +kernel)
theorem rows32 : Fast.Chunk cfg 32 4 :=
  Fast.Band.valid (r:=0) (k:=66) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119

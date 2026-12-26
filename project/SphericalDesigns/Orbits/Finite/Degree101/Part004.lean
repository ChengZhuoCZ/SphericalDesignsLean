import SphericalDesigns.Orbits.Finite.Degree101.Inputs

namespace SphericalDesigns.Orbits.Degree101
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows90 : Fast.Chunk cfg 90 5 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows95 : Fast.Chunk cfg 95 8 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows103 : Fast.Chunk cfg 103 8 :=
  Fast.Band.valid (r:=2) (k:=16) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree101

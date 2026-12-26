import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 1 :=
  Fast.Band.valid (r:=5) (k:=73) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=5) (k:=74) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122

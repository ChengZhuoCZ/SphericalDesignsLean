import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=5) (k:=12) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 1 :=
  Fast.Band.valid (r:=5) (k:=13) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=5) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

import SphericalDesigns.Orbits.Finite.Degree116.Inputs

namespace SphericalDesigns.Orbits.Degree116
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows606 : Fast.Chunk cfg 606 1 :=
  Fast.Band.valid (r:=6) (k:=25) (s:=1) (by decide +kernel)
theorem rows607 : Fast.Chunk cfg 607 1 :=
  Fast.Band.valid (r:=6) (k:=26) (s:=1) (by decide +kernel)
theorem rows608 : Fast.Chunk cfg 608 1 :=
  Fast.Band.valid (r:=6) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree116

import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 1 :=
  Fast.Band.valid (r:=6) (k:=1) (s:=1) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 1 :=
  Fast.Band.valid (r:=6) (k:=2) (s:=1) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 1 :=
  Fast.Band.valid (r:=6) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

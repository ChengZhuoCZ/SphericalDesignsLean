import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 1 :=
  Fast.Band.valid (r:=5) (k:=26) (s:=1) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 1 :=
  Fast.Band.valid (r:=5) (k:=27) (s:=1) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 1 :=
  Fast.Band.valid (r:=5) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows630 : Fast.Chunk cfg 630 1 :=
  Fast.Band.valid (r:=4) (k:=107) (s:=1) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=1) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 1 :=
  Fast.Band.valid (r:=4) (k:=109) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

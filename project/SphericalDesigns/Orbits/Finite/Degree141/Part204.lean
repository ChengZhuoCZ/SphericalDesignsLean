import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 1 :=
  Fast.Band.valid (r:=9) (k:=92) (s:=2) (by decide +kernel)
theorem rows613 : Fast.Chunk cfg 613 1 :=
  Fast.Band.valid (r:=9) (k:=94) (s:=2) (by decide +kernel)
theorem rows614 : Fast.Chunk cfg 614 1 :=
  Fast.Band.valid (r:=9) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

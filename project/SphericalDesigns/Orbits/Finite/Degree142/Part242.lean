import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows726 : Fast.Chunk cfg 726 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=1) (by decide +kernel)
theorem rows727 : Fast.Chunk cfg 727 1 :=
  Fast.Band.valid (r:=5) (k:=93) (s:=1) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 1 :=
  Fast.Band.valid (r:=5) (k:=94) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

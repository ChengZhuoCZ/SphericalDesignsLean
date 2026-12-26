import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows726 : Fast.Chunk cfg 726 1 :=
  Fast.Band.valid (r:=7) (k:=34) (s:=1) (by decide +kernel)
theorem rows727 : Fast.Chunk cfg 727 1 :=
  Fast.Band.valid (r:=7) (k:=35) (s:=1) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 1 :=
  Fast.Band.valid (r:=7) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122

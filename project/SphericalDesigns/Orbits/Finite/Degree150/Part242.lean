import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows726 : Fast.Chunk cfg 726 1 :=
  Fast.Band.valid (r:=5) (k:=72) (s:=1) (by decide +kernel)
theorem rows727 : Fast.Chunk cfg 727 1 :=
  Fast.Band.valid (r:=5) (k:=73) (s:=1) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 1 :=
  Fast.Band.valid (r:=5) (k:=74) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

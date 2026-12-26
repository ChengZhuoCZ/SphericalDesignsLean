import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows726 : Fast.Chunk cfg 726 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows727 : Fast.Chunk cfg 727 1 :=
  Fast.Band.valid (r:=13) (k:=26) (s:=2) (by decide +kernel)
theorem rows728 : Fast.Chunk cfg 728 1 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

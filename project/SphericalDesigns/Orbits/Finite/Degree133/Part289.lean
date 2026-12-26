import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows867 : Fast.Chunk cfg 867 1 :=
  Fast.Band.valid (r:=17) (k:=2) (s:=2) (by decide +kernel)
theorem rows868 : Fast.Chunk cfg 868 1 :=
  Fast.Band.valid (r:=17) (k:=4) (s:=2) (by decide +kernel)
theorem rows869 : Fast.Chunk cfg 869 1 :=
  Fast.Band.valid (r:=17) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

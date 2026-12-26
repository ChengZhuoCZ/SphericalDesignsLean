import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows867 : Fast.Chunk cfg 867 1 :=
  Fast.Band.valid (r:=7) (k:=7) (s:=1) (by decide +kernel)
theorem rows868 : Fast.Chunk cfg 868 1 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=1) (by decide +kernel)
theorem rows869 : Fast.Chunk cfg 869 1 :=
  Fast.Band.valid (r:=7) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

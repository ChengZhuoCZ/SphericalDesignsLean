import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows867 : Fast.Chunk cfg 867 1 :=
  Fast.Band.valid (r:=9) (k:=31) (s:=1) (by decide +kernel)
theorem rows868 : Fast.Chunk cfg 868 1 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=1) (by decide +kernel)
theorem rows869 : Fast.Chunk cfg 869 1 :=
  Fast.Band.valid (r:=9) (k:=33) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

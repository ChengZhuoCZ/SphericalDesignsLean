import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows825 : Fast.Chunk cfg 825 1 :=
  Fast.Band.valid (r:=9) (k:=7) (s:=1) (by decide +kernel)
theorem rows826 : Fast.Chunk cfg 826 1 :=
  Fast.Band.valid (r:=9) (k:=8) (s:=1) (by decide +kernel)
theorem rows827 : Fast.Chunk cfg 827 1 :=
  Fast.Band.valid (r:=9) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122

import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows825 : Fast.Chunk cfg 825 1 :=
  Fast.Band.valid (r:=8) (k:=34) (s:=1) (by decide +kernel)
theorem rows826 : Fast.Chunk cfg 826 1 :=
  Fast.Band.valid (r:=8) (k:=35) (s:=1) (by decide +kernel)
theorem rows827 : Fast.Chunk cfg 827 1 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

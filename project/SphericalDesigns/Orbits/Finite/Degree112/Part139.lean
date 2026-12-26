import SphericalDesigns.Orbits.Finite.Degree112.Inputs

namespace SphericalDesigns.Orbits.Degree112
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows824 : Fast.Chunk cfg 824 2 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)
theorem rows826 : Fast.Chunk cfg 826 1 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)
theorem rows827 : Fast.Chunk cfg 827 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree112

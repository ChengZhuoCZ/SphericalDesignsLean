import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows960 : Fast.Chunk cfg 960 1 :=
  Fast.Band.valid (r:=8) (k:=9) (s:=1) (by decide +kernel)
theorem rows961 : Fast.Chunk cfg 961 1 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=1) (by decide +kernel)
theorem rows962 : Fast.Chunk cfg 962 1 :=
  Fast.Band.valid (r:=8) (k:=11) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

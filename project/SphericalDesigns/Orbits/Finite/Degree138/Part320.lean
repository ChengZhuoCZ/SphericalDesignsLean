import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows960 : Fast.Chunk cfg 960 1 :=
  Fast.Band.valid (r:=10) (k:=21) (s:=1) (by decide +kernel)
theorem rows961 : Fast.Chunk cfg 961 1 :=
  Fast.Band.valid (r:=10) (k:=22) (s:=1) (by decide +kernel)
theorem rows962 : Fast.Chunk cfg 962 1 :=
  Fast.Band.valid (r:=10) (k:=23) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

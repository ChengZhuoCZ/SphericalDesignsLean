import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows954 : Fast.Chunk cfg 954 1 :=
  Fast.Band.valid (r:=10) (k:=15) (s:=1) (by decide +kernel)
theorem rows955 : Fast.Chunk cfg 955 1 :=
  Fast.Band.valid (r:=10) (k:=16) (s:=1) (by decide +kernel)
theorem rows956 : Fast.Chunk cfg 956 1 :=
  Fast.Band.valid (r:=10) (k:=17) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138

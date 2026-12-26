import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows954 : Fast.Chunk cfg 954 1 :=
  Fast.Band.valid (r:=28) (k:=6) (s:=2) (by decide +kernel)
theorem rows955 : Fast.Chunk cfg 955 1 :=
  Fast.Band.valid (r:=28) (k:=8) (s:=2) (by decide +kernel)
theorem rows956 : Fast.Chunk cfg 956 1 :=
  Fast.Band.valid (r:=29) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

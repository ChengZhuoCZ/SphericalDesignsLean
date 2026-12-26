import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows954 : Fast.Chunk cfg 954 1 :=
  Fast.Band.valid (r:=11) (k:=20) (s:=1) (by decide +kernel)
theorem rows955 : Fast.Chunk cfg 955 1 :=
  Fast.Band.valid (r:=11) (k:=21) (s:=1) (by decide +kernel)
theorem rows956 : Fast.Chunk cfg 956 1 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

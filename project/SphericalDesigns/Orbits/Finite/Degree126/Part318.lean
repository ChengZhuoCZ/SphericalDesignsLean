import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows954 : Fast.Chunk cfg 954 1 :=
  Fast.Band.valid (r:=10) (k:=45) (s:=1) (by decide +kernel)
theorem rows955 : Fast.Chunk cfg 955 1 :=
  Fast.Band.valid (r:=10) (k:=46) (s:=1) (by decide +kernel)
theorem rows956 : Fast.Chunk cfg 956 1 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

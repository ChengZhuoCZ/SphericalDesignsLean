import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows945 : Fast.Chunk cfg 945 1 :=
  Fast.Band.valid (r:=27) (k:=2) (s:=2) (by decide +kernel)
theorem rows946 : Fast.Chunk cfg 946 1 :=
  Fast.Band.valid (r:=27) (k:=4) (s:=2) (by decide +kernel)
theorem rows947 : Fast.Chunk cfg 947 1 :=
  Fast.Band.valid (r:=27) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

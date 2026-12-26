import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows945 : Fast.Chunk cfg 945 1 :=
  Fast.Band.valid (r:=9) (k:=1) (s:=1) (by decide +kernel)
theorem rows946 : Fast.Chunk cfg 946 1 :=
  Fast.Band.valid (r:=9) (k:=2) (s:=1) (by decide +kernel)
theorem rows947 : Fast.Chunk cfg 947 1 :=
  Fast.Band.valid (r:=9) (k:=3) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

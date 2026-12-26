import SphericalDesigns.Orbits.Finite.Degree122.Inputs

namespace SphericalDesigns.Orbits.Degree122
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows945 : Fast.Chunk cfg 945 1 :=
  Fast.Band.valid (r:=11) (k:=33) (s:=1) (by decide +kernel)
theorem rows946 : Fast.Chunk cfg 946 1 :=
  Fast.Band.valid (r:=11) (k:=34) (s:=1) (by decide +kernel)
theorem rows947 : Fast.Chunk cfg 947 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree122

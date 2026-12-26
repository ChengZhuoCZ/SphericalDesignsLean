import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1077 : Fast.Chunk cfg 1077 1 :=
  Fast.Band.valid (r:=9) (k:=43) (s:=1) (by decide +kernel)
theorem rows1078 : Fast.Chunk cfg 1078 1 :=
  Fast.Band.valid (r:=9) (k:=44) (s:=1) (by decide +kernel)
theorem rows1079 : Fast.Chunk cfg 1079 1 :=
  Fast.Band.valid (r:=9) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

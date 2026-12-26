import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1230 : Fast.Chunk cfg 1230 1 :=
  Fast.Band.valid (r:=12) (k:=43) (s:=1) (by decide +kernel)
theorem rows1231 : Fast.Chunk cfg 1231 1 :=
  Fast.Band.valid (r:=12) (k:=44) (s:=1) (by decide +kernel)
theorem rows1232 : Fast.Chunk cfg 1232 1 :=
  Fast.Band.valid (r:=12) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

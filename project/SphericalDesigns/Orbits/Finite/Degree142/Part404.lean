import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1212 : Fast.Chunk cfg 1212 1 :=
  Fast.Band.valid (r:=12) (k:=25) (s:=1) (by decide +kernel)
theorem rows1213 : Fast.Chunk cfg 1213 1 :=
  Fast.Band.valid (r:=12) (k:=26) (s:=1) (by decide +kernel)
theorem rows1214 : Fast.Chunk cfg 1214 1 :=
  Fast.Band.valid (r:=12) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

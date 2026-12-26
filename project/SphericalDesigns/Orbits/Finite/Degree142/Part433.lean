import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1299 : Fast.Chunk cfg 1299 1 :=
  Fast.Band.valid (r:=14) (k:=26) (s:=1) (by decide +kernel)
theorem rows1300 : Fast.Chunk cfg 1300 1 :=
  Fast.Band.valid (r:=14) (k:=27) (s:=1) (by decide +kernel)
theorem rows1301 : Fast.Chunk cfg 1301 1 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

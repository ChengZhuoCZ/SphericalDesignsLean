import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1326 : Fast.Chunk cfg 1326 1 :=
  Fast.Band.valid (r:=15) (k:=22) (s:=1) (by decide +kernel)
theorem rows1327 : Fast.Chunk cfg 1327 1 :=
  Fast.Band.valid (r:=16) (k:=0) (s:=1) (by decide +kernel)
theorem rows1328 : Fast.Chunk cfg 1328 1 :=
  Fast.Band.valid (r:=16) (k:=1) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

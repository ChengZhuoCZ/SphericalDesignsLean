import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1320 : Fast.Chunk cfg 1320 1 :=
  Fast.Band.valid (r:=15) (k:=16) (s:=1) (by decide +kernel)
theorem rows1321 : Fast.Chunk cfg 1321 1 :=
  Fast.Band.valid (r:=15) (k:=17) (s:=1) (by decide +kernel)
theorem rows1322 : Fast.Chunk cfg 1322 1 :=
  Fast.Band.valid (r:=15) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

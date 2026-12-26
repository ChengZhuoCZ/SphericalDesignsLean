import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows933 : Fast.Chunk cfg 933 1 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows934 : Fast.Chunk cfg 934 1 :=
  Fast.Band.valid (r:=8) (k:=15) (s:=1) (by decide +kernel)
theorem rows935 : Fast.Chunk cfg 935 1 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

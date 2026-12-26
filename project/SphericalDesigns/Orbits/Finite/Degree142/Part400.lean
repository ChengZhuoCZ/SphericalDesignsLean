import SphericalDesigns.Orbits.Finite.Degree142.Inputs

namespace SphericalDesigns.Orbits.Degree142
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1200 : Fast.Chunk cfg 1200 1 :=
  Fast.Band.valid (r:=12) (k:=13) (s:=1) (by decide +kernel)
theorem rows1201 : Fast.Chunk cfg 1201 1 :=
  Fast.Band.valid (r:=12) (k:=14) (s:=1) (by decide +kernel)
theorem rows1202 : Fast.Chunk cfg 1202 1 :=
  Fast.Band.valid (r:=12) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree142

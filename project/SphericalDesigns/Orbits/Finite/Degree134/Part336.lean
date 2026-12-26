import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1008 : Fast.Chunk cfg 1008 1 :=
  Fast.Band.valid (r:=10) (k:=19) (s:=1) (by decide +kernel)
theorem rows1009 : Fast.Chunk cfg 1009 1 :=
  Fast.Band.valid (r:=10) (k:=20) (s:=1) (by decide +kernel)
theorem rows1010 : Fast.Chunk cfg 1010 1 :=
  Fast.Band.valid (r:=10) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

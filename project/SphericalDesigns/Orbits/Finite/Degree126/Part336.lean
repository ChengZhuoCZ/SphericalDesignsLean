import SphericalDesigns.Orbits.Finite.Degree126.Inputs

namespace SphericalDesigns.Orbits.Degree126
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1008 : Fast.Chunk cfg 1008 1 :=
  Fast.Band.valid (r:=12) (k:=13) (s:=1) (by decide +kernel)
theorem rows1009 : Fast.Chunk cfg 1009 1 :=
  Fast.Band.valid (r:=12) (k:=14) (s:=1) (by decide +kernel)
theorem rows1010 : Fast.Chunk cfg 1010 1 :=
  Fast.Band.valid (r:=12) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree126

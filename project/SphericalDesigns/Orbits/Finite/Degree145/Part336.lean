import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1008 : Fast.Chunk cfg 1008 1 :=
  Fast.Band.valid (r:=18) (k:=2) (s:=2) (by decide +kernel)
theorem rows1009 : Fast.Chunk cfg 1009 1 :=
  Fast.Band.valid (r:=18) (k:=4) (s:=2) (by decide +kernel)
theorem rows1010 : Fast.Chunk cfg 1010 1 :=
  Fast.Band.valid (r:=18) (k:=6) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

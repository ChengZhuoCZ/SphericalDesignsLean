import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1002 : Fast.Chunk cfg 1002 1 :=
  Fast.Band.valid (r:=17) (k:=68) (s:=2) (by decide +kernel)
theorem rows1003 : Fast.Chunk cfg 1003 1 :=
  Fast.Band.valid (r:=17) (k:=70) (s:=2) (by decide +kernel)
theorem rows1004 : Fast.Chunk cfg 1004 1 :=
  Fast.Band.valid (r:=17) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

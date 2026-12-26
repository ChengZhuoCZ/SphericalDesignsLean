import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1002 : Fast.Chunk cfg 1002 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=1) (by decide +kernel)
theorem rows1003 : Fast.Chunk cfg 1003 1 :=
  Fast.Band.valid (r:=13) (k:=3) (s:=1) (by decide +kernel)
theorem rows1004 : Fast.Chunk cfg 1004 1 :=
  Fast.Band.valid (r:=13) (k:=4) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

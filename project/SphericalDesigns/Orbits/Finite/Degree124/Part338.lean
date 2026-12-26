import SphericalDesigns.Orbits.Finite.Degree124.Inputs

namespace SphericalDesigns.Orbits.Degree124
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1014 : Fast.Chunk cfg 1014 1 :=
  Fast.Band.valid (r:=13) (k:=14) (s:=1) (by decide +kernel)
theorem rows1015 : Fast.Chunk cfg 1015 1 :=
  Fast.Band.valid (r:=13) (k:=15) (s:=1) (by decide +kernel)
theorem rows1016 : Fast.Chunk cfg 1016 1 :=
  Fast.Band.valid (r:=13) (k:=16) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree124

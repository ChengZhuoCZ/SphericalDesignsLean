import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1047 : Fast.Chunk cfg 1047 1 :=
  Fast.Band.valid (r:=10) (k:=38) (s:=1) (by decide +kernel)
theorem rows1048 : Fast.Chunk cfg 1048 1 :=
  Fast.Band.valid (r:=10) (k:=39) (s:=1) (by decide +kernel)
theorem rows1049 : Fast.Chunk cfg 1049 1 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

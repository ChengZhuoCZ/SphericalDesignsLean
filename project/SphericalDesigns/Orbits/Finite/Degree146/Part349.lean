import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1047 : Fast.Chunk cfg 1047 1 :=
  Fast.Band.valid (r:=9) (k:=13) (s:=1) (by decide +kernel)
theorem rows1048 : Fast.Chunk cfg 1048 1 :=
  Fast.Band.valid (r:=9) (k:=14) (s:=1) (by decide +kernel)
theorem rows1049 : Fast.Chunk cfg 1049 1 :=
  Fast.Band.valid (r:=9) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

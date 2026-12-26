import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1059 : Fast.Chunk cfg 1059 1 :=
  Fast.Band.valid (r:=9) (k:=25) (s:=1) (by decide +kernel)
theorem rows1060 : Fast.Chunk cfg 1060 1 :=
  Fast.Band.valid (r:=9) (k:=26) (s:=1) (by decide +kernel)
theorem rows1061 : Fast.Chunk cfg 1061 1 :=
  Fast.Band.valid (r:=9) (k:=27) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

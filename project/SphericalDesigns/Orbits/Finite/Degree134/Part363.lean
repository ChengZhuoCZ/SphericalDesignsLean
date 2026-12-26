import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1089 : Fast.Chunk cfg 1089 1 :=
  Fast.Band.valid (r:=11) (k:=45) (s:=1) (by decide +kernel)
theorem rows1090 : Fast.Chunk cfg 1090 1 :=
  Fast.Band.valid (r:=11) (k:=46) (s:=1) (by decide +kernel)
theorem rows1091 : Fast.Chunk cfg 1091 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

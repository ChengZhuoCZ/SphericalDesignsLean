import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1089 : Fast.Chunk cfg 1089 1 :=
  Fast.Band.valid (r:=9) (k:=55) (s:=1) (by decide +kernel)
theorem rows1090 : Fast.Chunk cfg 1090 1 :=
  Fast.Band.valid (r:=9) (k:=56) (s:=1) (by decide +kernel)
theorem rows1091 : Fast.Chunk cfg 1091 1 :=
  Fast.Band.valid (r:=9) (k:=57) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

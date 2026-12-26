import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1230 : Fast.Chunk cfg 1230 1 :=
  Fast.Band.valid (r:=11) (k:=54) (s:=1) (by decide +kernel)
theorem rows1231 : Fast.Chunk cfg 1231 1 :=
  Fast.Band.valid (r:=11) (k:=55) (s:=1) (by decide +kernel)
theorem rows1232 : Fast.Chunk cfg 1232 1 :=
  Fast.Band.valid (r:=11) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

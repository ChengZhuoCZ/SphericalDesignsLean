import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows216 : Fast.Chunk cfg 216 2 :=
  Fast.Band.valid (r:=1) (k:=102) (s:=1) (by decide +kernel)
theorem rows218 : Fast.Chunk cfg 218 2 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=1) (by decide +kernel)
theorem rows220 : Fast.Chunk cfg 220 1 :=
  Fast.Band.valid (r:=1) (k:=106) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

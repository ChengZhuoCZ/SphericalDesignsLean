import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows406 : Fast.Chunk cfg 406 2 :=
  Fast.Band.valid (r:=3) (k:=86) (s:=1) (by decide +kernel)
theorem rows408 : Fast.Chunk cfg 408 2 :=
  Fast.Band.valid (r:=3) (k:=88) (s:=1) (by decide +kernel)
theorem rows410 : Fast.Chunk cfg 410 1 :=
  Fast.Band.valid (r:=3) (k:=90) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

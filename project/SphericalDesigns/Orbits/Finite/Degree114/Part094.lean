import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows560 : Fast.Chunk cfg 560 2 :=
  Fast.Band.valid (r:=5) (k:=66) (s:=1) (by decide +kernel)
theorem rows562 : Fast.Chunk cfg 562 2 :=
  Fast.Band.valid (r:=5) (k:=68) (s:=1) (by decide +kernel)
theorem rows564 : Fast.Chunk cfg 564 2 :=
  Fast.Band.valid (r:=5) (k:=70) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

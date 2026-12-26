import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows174 : Fast.Chunk cfg 174 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=1) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 2 :=
  Fast.Band.valid (r:=1) (k:=62) (s:=1) (by decide +kernel)
theorem rows178 : Fast.Chunk cfg 178 2 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114

import SphericalDesigns.Orbits.Finite.Degree134.Inputs

namespace SphericalDesigns.Orbits.Degree134
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1152 : Fast.Chunk cfg 1152 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=1) (by decide +kernel)
theorem rows1153 : Fast.Chunk cfg 1153 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)
theorem rows1154 : Fast.Chunk cfg 1154 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree134

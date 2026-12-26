import SphericalDesigns.Orbits.Finite.Degree145.Inputs

namespace SphericalDesigns.Orbits.Degree145
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1152 : Fast.Chunk cfg 1152 1 :=
  Fast.Band.valid (r:=22) (k:=18) (s:=2) (by decide +kernel)
theorem rows1153 : Fast.Chunk cfg 1153 1 :=
  Fast.Band.valid (r:=22) (k:=20) (s:=2) (by decide +kernel)
theorem rows1154 : Fast.Chunk cfg 1154 1 :=
  Fast.Band.valid (r:=22) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree145

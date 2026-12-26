import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1176 : Fast.Chunk cfg 1176 1 :=
  Fast.Band.valid (r:=13) (k:=20) (s:=1) (by decide +kernel)
theorem rows1177 : Fast.Chunk cfg 1177 1 :=
  Fast.Band.valid (r:=13) (k:=21) (s:=1) (by decide +kernel)
theorem rows1178 : Fast.Chunk cfg 1178 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

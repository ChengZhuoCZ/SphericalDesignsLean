import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1179 : Fast.Chunk cfg 1179 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)
theorem rows1180 : Fast.Chunk cfg 1180 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=1) (by decide +kernel)
theorem rows1181 : Fast.Chunk cfg 1181 1 :=
  Fast.Band.valid (r:=13) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

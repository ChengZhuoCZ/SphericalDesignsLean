import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1212 : Fast.Chunk cfg 1212 1 :=
  Fast.Band.valid (r:=14) (k:=23) (s:=1) (by decide +kernel)
theorem rows1213 : Fast.Chunk cfg 1213 1 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=1) (by decide +kernel)
theorem rows1214 : Fast.Chunk cfg 1214 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

import SphericalDesigns.Orbits.Finite.Degree136.Inputs

namespace SphericalDesigns.Orbits.Degree136
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1227 : Fast.Chunk cfg 1227 1 :=
  Fast.Band.valid (r:=15) (k:=13) (s:=1) (by decide +kernel)
theorem rows1228 : Fast.Chunk cfg 1228 1 :=
  Fast.Band.valid (r:=15) (k:=14) (s:=1) (by decide +kernel)
theorem rows1229 : Fast.Chunk cfg 1229 1 :=
  Fast.Band.valid (r:=15) (k:=15) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree136

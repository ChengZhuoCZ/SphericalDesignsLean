import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1362 : Fast.Chunk cfg 1362 1 :=
  Fast.Band.valid (r:=14) (k:=33) (s:=1) (by decide +kernel)
theorem rows1363 : Fast.Chunk cfg 1363 1 :=
  Fast.Band.valid (r:=14) (k:=34) (s:=1) (by decide +kernel)
theorem rows1364 : Fast.Chunk cfg 1364 1 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

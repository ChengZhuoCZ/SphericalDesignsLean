import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1341 : Fast.Chunk cfg 1341 1 :=
  Fast.Band.valid (r:=14) (k:=12) (s:=1) (by decide +kernel)
theorem rows1342 : Fast.Chunk cfg 1342 1 :=
  Fast.Band.valid (r:=14) (k:=13) (s:=1) (by decide +kernel)
theorem rows1343 : Fast.Chunk cfg 1343 1 :=
  Fast.Band.valid (r:=14) (k:=14) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

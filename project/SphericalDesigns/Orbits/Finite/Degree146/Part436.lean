import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1308 : Fast.Chunk cfg 1308 1 :=
  Fast.Band.valid (r:=13) (k:=22) (s:=1) (by decide +kernel)
theorem rows1309 : Fast.Chunk cfg 1309 1 :=
  Fast.Band.valid (r:=13) (k:=23) (s:=1) (by decide +kernel)
theorem rows1310 : Fast.Chunk cfg 1310 1 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

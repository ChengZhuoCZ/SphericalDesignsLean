import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows339 : Fast.Chunk cfg 339 1 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows340 : Fast.Chunk cfg 340 1 :=
  Fast.Band.valid (r:=5) (k:=22) (s:=2) (by decide +kernel)
theorem rows341 : Fast.Chunk cfg 341 1 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

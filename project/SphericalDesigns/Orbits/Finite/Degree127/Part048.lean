import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 2 :=
  Fast.Band.valid (r:=5) (k:=16) (s:=2) (by decide +kernel)
theorem rows289 : Fast.Chunk cfg 289 2 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)
theorem rows291 : Fast.Chunk cfg 291 2 :=
  Fast.Band.valid (r:=5) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

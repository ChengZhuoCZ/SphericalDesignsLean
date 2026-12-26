import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows341 : Fast.Chunk cfg 341 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows343 : Fast.Chunk cfg 343 2 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows345 : Fast.Chunk cfg 345 2 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

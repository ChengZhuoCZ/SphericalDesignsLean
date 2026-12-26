import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows509 : Fast.Chunk cfg 509 2 :=
  Fast.Band.valid (r:=12) (k:=12) (s:=2) (by decide +kernel)
theorem rows511 : Fast.Chunk cfg 511 2 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=2) (by decide +kernel)
theorem rows513 : Fast.Chunk cfg 513 2 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

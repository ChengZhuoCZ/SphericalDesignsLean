import SphericalDesigns.Orbits.Finite.Degree127.Inputs

namespace SphericalDesigns.Orbits.Degree127
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows77 : Fast.Chunk cfg 77 2 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows79 : Fast.Chunk cfg 79 2 :=
  Fast.Band.valid (r:=1) (k:=32) (s:=2) (by decide +kernel)
theorem rows81 : Fast.Chunk cfg 81 2 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree127

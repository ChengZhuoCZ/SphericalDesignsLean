import SphericalDesigns.Orbits.Finite.Degree110.Inputs

namespace SphericalDesigns.Orbits.Degree110
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows623 : Fast.Chunk cfg 623 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)
theorem rows627 : Fast.Chunk cfg 627 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree110

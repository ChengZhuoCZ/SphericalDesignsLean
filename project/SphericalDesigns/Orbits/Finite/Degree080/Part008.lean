import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows158 : Fast.Chunk cfg 158 7 :=
  Fast.Band.valid (r:=2) (k:=7) (s:=1) (by decide +kernel)
theorem rows165 : Fast.Chunk cfg 165 7 :=
  Fast.Band.valid (r:=2) (k:=14) (s:=1) (by decide +kernel)
theorem rows172 : Fast.Chunk cfg 172 7 :=
  Fast.Band.valid (r:=2) (k:=21) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080

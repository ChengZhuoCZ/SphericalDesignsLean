import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows219 : Fast.Chunk cfg 219 1 :=
  Fast.Band.valid (r:=3) (k:=20) (s:=2) (by decide +kernel)
theorem rows220 : Fast.Chunk cfg 220 1 :=
  Fast.Band.valid (r:=3) (k:=22) (s:=2) (by decide +kernel)
theorem rows221 : Fast.Chunk cfg 221 1 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

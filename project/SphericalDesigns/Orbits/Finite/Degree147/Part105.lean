import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows315 : Fast.Chunk cfg 315 1 :=
  Fast.Band.valid (r:=4) (k:=88) (s:=2) (by decide +kernel)
theorem rows316 : Fast.Chunk cfg 316 1 :=
  Fast.Band.valid (r:=4) (k:=90) (s:=2) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 1 :=
  Fast.Band.valid (r:=4) (k:=92) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

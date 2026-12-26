import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows426 : Fast.Chunk cfg 426 1 :=
  Fast.Band.valid (r:=6) (k:=86) (s:=2) (by decide +kernel)
theorem rows427 : Fast.Chunk cfg 427 1 :=
  Fast.Band.valid (r:=6) (k:=88) (s:=2) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 1 :=
  Fast.Band.valid (r:=6) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

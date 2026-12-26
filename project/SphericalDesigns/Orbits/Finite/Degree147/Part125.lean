import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows375 : Fast.Chunk cfg 375 1 :=
  Fast.Band.valid (r:=5) (k:=92) (s:=2) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 1 :=
  Fast.Band.valid (r:=5) (k:=94) (s:=2) (by decide +kernel)
theorem rows377 : Fast.Chunk cfg 377 1 :=
  Fast.Band.valid (r:=5) (k:=96) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

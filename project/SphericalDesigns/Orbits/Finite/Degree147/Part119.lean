import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows357 : Fast.Chunk cfg 357 1 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=2) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 1 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows318 : Fast.Chunk cfg 318 1 :=
  Fast.Band.valid (r:=4) (k:=94) (s:=2) (by decide +kernel)
theorem rows319 : Fast.Chunk cfg 319 1 :=
  Fast.Band.valid (r:=4) (k:=96) (s:=2) (by decide +kernel)
theorem rows320 : Fast.Chunk cfg 320 1 :=
  Fast.Band.valid (r:=4) (k:=98) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

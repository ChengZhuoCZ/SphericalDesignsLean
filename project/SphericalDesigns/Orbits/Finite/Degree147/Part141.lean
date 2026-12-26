import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 1 :=
  Fast.Band.valid (r:=6) (k:=80) (s:=2) (by decide +kernel)
theorem rows424 : Fast.Chunk cfg 424 1 :=
  Fast.Band.valid (r:=6) (k:=82) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 1 :=
  Fast.Band.valid (r:=6) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

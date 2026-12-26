import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows393 : Fast.Chunk cfg 393 1 :=
  Fast.Band.valid (r:=6) (k:=20) (s:=2) (by decide +kernel)
theorem rows394 : Fast.Chunk cfg 394 1 :=
  Fast.Band.valid (r:=6) (k:=22) (s:=2) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 1 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

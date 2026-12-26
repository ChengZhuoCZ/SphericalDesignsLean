import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1305 : Fast.Chunk cfg 1305 1 :=
  Fast.Band.valid (r:=14) (k:=4) (s:=1) (by decide +kernel)
theorem rows1306 : Fast.Chunk cfg 1306 1 :=
  Fast.Band.valid (r:=14) (k:=5) (s:=1) (by decide +kernel)
theorem rows1307 : Fast.Chunk cfg 1307 1 :=
  Fast.Band.valid (r:=14) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows624 : Fast.Chunk cfg 624 1 :=
  Fast.Band.valid (r:=4) (k:=93) (s:=1) (by decide +kernel)
theorem rows625 : Fast.Chunk cfg 625 1 :=
  Fast.Band.valid (r:=4) (k:=94) (s:=1) (by decide +kernel)
theorem rows626 : Fast.Chunk cfg 626 1 :=
  Fast.Band.valid (r:=4) (k:=95) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

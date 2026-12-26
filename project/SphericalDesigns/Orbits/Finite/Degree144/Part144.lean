import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows432 : Fast.Chunk cfg 432 1 :=
  Fast.Band.valid (r:=3) (k:=22) (s:=1) (by decide +kernel)
theorem rows433 : Fast.Chunk cfg 433 1 :=
  Fast.Band.valid (r:=3) (k:=23) (s:=1) (by decide +kernel)
theorem rows434 : Fast.Chunk cfg 434 1 :=
  Fast.Band.valid (r:=3) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

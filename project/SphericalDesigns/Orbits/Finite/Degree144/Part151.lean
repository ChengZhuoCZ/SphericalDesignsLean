import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 1 :=
  Fast.Band.valid (r:=3) (k:=43) (s:=1) (by decide +kernel)
theorem rows454 : Fast.Chunk cfg 454 1 :=
  Fast.Band.valid (r:=3) (k:=44) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 1 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

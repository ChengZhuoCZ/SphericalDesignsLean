import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows603 : Fast.Chunk cfg 603 1 :=
  Fast.Band.valid (r:=4) (k:=72) (s:=1) (by decide +kernel)
theorem rows604 : Fast.Chunk cfg 604 1 :=
  Fast.Band.valid (r:=4) (k:=73) (s:=1) (by decide +kernel)
theorem rows605 : Fast.Chunk cfg 605 1 :=
  Fast.Band.valid (r:=4) (k:=74) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

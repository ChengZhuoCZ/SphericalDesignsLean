import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows636 : Fast.Chunk cfg 636 1 :=
  Fast.Band.valid (r:=4) (k:=105) (s:=1) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 1 :=
  Fast.Band.valid (r:=4) (k:=106) (s:=1) (by decide +kernel)
theorem rows638 : Fast.Chunk cfg 638 1 :=
  Fast.Band.valid (r:=4) (k:=107) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

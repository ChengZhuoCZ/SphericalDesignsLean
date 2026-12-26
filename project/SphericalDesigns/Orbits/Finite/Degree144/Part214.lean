import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows642 : Fast.Chunk cfg 642 1 :=
  Fast.Band.valid (r:=4) (k:=111) (s:=1) (by decide +kernel)
theorem rows643 : Fast.Chunk cfg 643 1 :=
  Fast.Band.valid (r:=4) (k:=112) (s:=1) (by decide +kernel)
theorem rows644 : Fast.Chunk cfg 644 1 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

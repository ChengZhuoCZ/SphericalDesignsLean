import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows639 : Fast.Chunk cfg 639 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=1) (by decide +kernel)
theorem rows640 : Fast.Chunk cfg 640 1 :=
  Fast.Band.valid (r:=4) (k:=109) (s:=1) (by decide +kernel)
theorem rows641 : Fast.Chunk cfg 641 1 :=
  Fast.Band.valid (r:=4) (k:=110) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

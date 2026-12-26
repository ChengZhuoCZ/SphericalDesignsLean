import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows372 : Fast.Chunk cfg 372 1 :=
  Fast.Band.valid (r:=2) (k:=81) (s:=1) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=1) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 1 :=
  Fast.Band.valid (r:=2) (k:=83) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

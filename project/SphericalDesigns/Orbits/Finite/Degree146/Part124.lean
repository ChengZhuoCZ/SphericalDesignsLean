import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows372 : Fast.Chunk cfg 372 1 :=
  Fast.Band.valid (r:=2) (k:=87) (s:=1) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 1 :=
  Fast.Band.valid (r:=2) (k:=88) (s:=1) (by decide +kernel)
theorem rows374 : Fast.Chunk cfg 374 1 :=
  Fast.Band.valid (r:=2) (k:=89) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

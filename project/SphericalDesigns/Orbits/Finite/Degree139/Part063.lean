import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows374 : Fast.Chunk cfg 374 2 :=
  Fast.Band.valid (r:=6) (k:=60) (s:=2) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 2 :=
  Fast.Band.valid (r:=6) (k:=64) (s:=2) (by decide +kernel)
theorem rows378 : Fast.Chunk cfg 378 2 :=
  Fast.Band.valid (r:=6) (k:=68) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

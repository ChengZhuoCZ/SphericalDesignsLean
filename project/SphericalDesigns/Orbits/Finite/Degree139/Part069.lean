import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows410 : Fast.Chunk cfg 410 2 :=
  Fast.Band.valid (r:=7) (k:=52) (s:=2) (by decide +kernel)
theorem rows412 : Fast.Chunk cfg 412 2 :=
  Fast.Band.valid (r:=7) (k:=56) (s:=2) (by decide +kernel)
theorem rows414 : Fast.Chunk cfg 414 2 :=
  Fast.Band.valid (r:=7) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

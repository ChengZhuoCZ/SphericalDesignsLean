import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows362 : Fast.Chunk cfg 362 2 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 2 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows366 : Fast.Chunk cfg 366 2 :=
  Fast.Band.valid (r:=6) (k:=44) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

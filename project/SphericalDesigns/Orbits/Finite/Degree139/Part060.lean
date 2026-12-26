import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows356 : Fast.Chunk cfg 356 2 :=
  Fast.Band.valid (r:=6) (k:=24) (s:=2) (by decide +kernel)
theorem rows358 : Fast.Chunk cfg 358 2 :=
  Fast.Band.valid (r:=6) (k:=28) (s:=2) (by decide +kernel)
theorem rows360 : Fast.Chunk cfg 360 2 :=
  Fast.Band.valid (r:=6) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows386 : Fast.Chunk cfg 386 2 :=
  Fast.Band.valid (r:=7) (k:=4) (s:=2) (by decide +kernel)
theorem rows388 : Fast.Chunk cfg 388 2 :=
  Fast.Band.valid (r:=7) (k:=8) (s:=2) (by decide +kernel)
theorem rows390 : Fast.Chunk cfg 390 2 :=
  Fast.Band.valid (r:=7) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

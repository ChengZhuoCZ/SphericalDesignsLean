import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows463 : Fast.Chunk cfg 463 2 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=2) (by decide +kernel)
theorem rows465 : Fast.Chunk cfg 465 2 :=
  Fast.Band.valid (r:=9) (k:=32) (s:=2) (by decide +kernel)
theorem rows467 : Fast.Chunk cfg 467 2 :=
  Fast.Band.valid (r:=9) (k:=36) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

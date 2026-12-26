import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=8) (k:=52) (s:=2) (by decide +kernel)
theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=8) (k:=56) (s:=2) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 2 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

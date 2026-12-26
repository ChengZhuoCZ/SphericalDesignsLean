import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows95 : Fast.Chunk cfg 95 2 :=
  Fast.Band.valid (r:=1) (k:=52) (s:=2) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 2 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows99 : Fast.Chunk cfg 99 2 :=
  Fast.Band.valid (r:=1) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

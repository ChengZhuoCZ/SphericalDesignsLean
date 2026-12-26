import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows119 : Fast.Chunk cfg 119 2 :=
  Fast.Band.valid (r:=1) (k:=100) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 2 :=
  Fast.Band.valid (r:=1) (k:=104) (s:=2) (by decide +kernel)
theorem rows123 : Fast.Chunk cfg 123 2 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

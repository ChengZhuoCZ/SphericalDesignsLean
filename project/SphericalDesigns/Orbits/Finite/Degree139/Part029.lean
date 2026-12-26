import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows172 : Fast.Chunk cfg 172 2 :=
  Fast.Band.valid (r:=2) (k:=76) (s:=2) (by decide +kernel)
theorem rows174 : Fast.Chunk cfg 174 2 :=
  Fast.Band.valid (r:=2) (k:=80) (s:=2) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 2 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

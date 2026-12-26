import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows154 : Fast.Chunk cfg 154 2 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=2) (by decide +kernel)
theorem rows156 : Fast.Chunk cfg 156 2 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=2) (by decide +kernel)
theorem rows158 : Fast.Chunk cfg 158 2 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139

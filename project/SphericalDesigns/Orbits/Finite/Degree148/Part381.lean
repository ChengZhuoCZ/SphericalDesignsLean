import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1143 : Fast.Chunk cfg 1143 1 :=
  Fast.Band.valid (r:=12) (k:=16) (s:=1) (by decide +kernel)
theorem rows1144 : Fast.Chunk cfg 1144 1 :=
  Fast.Band.valid (r:=12) (k:=17) (s:=1) (by decide +kernel)
theorem rows1145 : Fast.Chunk cfg 1145 1 :=
  Fast.Band.valid (r:=12) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

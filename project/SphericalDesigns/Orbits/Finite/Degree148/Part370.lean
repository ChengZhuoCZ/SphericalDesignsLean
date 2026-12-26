import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1110 : Fast.Chunk cfg 1110 1 :=
  Fast.Band.valid (r:=11) (k:=22) (s:=1) (by decide +kernel)
theorem rows1111 : Fast.Chunk cfg 1111 1 :=
  Fast.Band.valid (r:=11) (k:=23) (s:=1) (by decide +kernel)
theorem rows1112 : Fast.Chunk cfg 1112 1 :=
  Fast.Band.valid (r:=11) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

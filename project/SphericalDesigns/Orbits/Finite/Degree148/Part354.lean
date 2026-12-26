import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1062 : Fast.Chunk cfg 1062 1 :=
  Fast.Band.valid (r:=10) (k:=23) (s:=1) (by decide +kernel)
theorem rows1063 : Fast.Chunk cfg 1063 1 :=
  Fast.Band.valid (r:=10) (k:=24) (s:=1) (by decide +kernel)
theorem rows1064 : Fast.Chunk cfg 1064 1 :=
  Fast.Band.valid (r:=10) (k:=25) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148

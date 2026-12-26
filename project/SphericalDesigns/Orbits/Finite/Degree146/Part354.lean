import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1062 : Fast.Chunk cfg 1062 1 :=
  Fast.Band.valid (r:=9) (k:=28) (s:=1) (by decide +kernel)
theorem rows1063 : Fast.Chunk cfg 1063 1 :=
  Fast.Band.valid (r:=9) (k:=29) (s:=1) (by decide +kernel)
theorem rows1064 : Fast.Chunk cfg 1064 1 :=
  Fast.Band.valid (r:=9) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146

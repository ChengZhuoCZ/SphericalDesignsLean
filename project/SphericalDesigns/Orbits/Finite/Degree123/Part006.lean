import SphericalDesigns.Orbits.Finite.Degree123.Inputs

namespace SphericalDesigns.Orbits.Degree123
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows54 : Fast.Chunk cfg 54 3 :=
  Fast.Band.valid (r:=0) (k:=110) (s:=2) (by decide +kernel)
theorem rows57 : Fast.Chunk cfg 57 3 :=
  Fast.Band.valid (r:=0) (k:=116) (s:=2) (by decide +kernel)
theorem rows60 : Fast.Chunk cfg 60 1 :=
  Fast.Band.valid (r:=0) (k:=122) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree123

import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 3 :=
  Fast.Band.valid (r:=0) (k:=37) (s:=1) (by decide +kernel)
theorem rows39 : Fast.Chunk cfg 39 3 :=
  Fast.Band.valid (r:=0) (k:=40) (s:=1) (by decide +kernel)
theorem rows42 : Fast.Chunk cfg 42 3 :=
  Fast.Band.valid (r:=0) (k:=43) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100

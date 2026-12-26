import SphericalDesigns.Orbits.Finite.Degree076.Inputs

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows36 : Fast.Chunk cfg 36 6 :=
  Fast.Band.valid (r:=0) (k:=37) (s:=1) (by decide +kernel)
theorem rows42 : Fast.Chunk cfg 42 6 :=
  Fast.Band.valid (r:=0) (k:=43) (s:=1) (by decide +kernel)
theorem rows48 : Fast.Chunk cfg 48 6 :=
  Fast.Band.valid (r:=0) (k:=49) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree076

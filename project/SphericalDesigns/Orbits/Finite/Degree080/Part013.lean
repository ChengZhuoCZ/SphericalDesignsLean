import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows261 : Fast.Chunk cfg 261 2 :=
  Fast.Band.valid (r:=3) (k:=49) (s:=1) (by decide +kernel)
theorem rows263 : Fast.Chunk cfg 263 7 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows270 : Fast.Chunk cfg 270 7 :=
  Fast.Band.valid (r:=4) (k:=7) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080

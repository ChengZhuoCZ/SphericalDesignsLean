import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows578 : Fast.Chunk cfg 578 3 :=
  Fast.Band.valid (r:=8) (k:=27) (s:=1) (by decide +kernel)
theorem rows581 : Fast.Chunk cfg 581 3 :=
  Fast.Band.valid (r:=8) (k:=30) (s:=1) (by decide +kernel)
theorem rows584 : Fast.Chunk cfg 584 3 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

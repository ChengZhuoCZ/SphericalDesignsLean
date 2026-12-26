import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows629 : Fast.Chunk cfg 629 3 :=
  Fast.Band.valid (r:=11) (k:=3) (s:=1) (by decide +kernel)
theorem rows632 : Fast.Chunk cfg 632 3 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=1) (by decide +kernel)
theorem rows635 : Fast.Chunk cfg 635 1 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows722 : Fast.Chunk cfg 722 2 :=
  Fast.Band.valid (r:=11) (k:=8) (s:=1) (by decide +kernel)
theorem rows724 : Fast.Chunk cfg 724 2 :=
  Fast.Band.valid (r:=11) (k:=10) (s:=1) (by decide +kernel)
theorem rows726 : Fast.Chunk cfg 726 2 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

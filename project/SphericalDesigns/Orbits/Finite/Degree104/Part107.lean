import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows635 : Fast.Chunk cfg 635 2 :=
  Fast.Band.valid (r:=8) (k:=20) (s:=1) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 2 :=
  Fast.Band.valid (r:=8) (k:=22) (s:=1) (by decide +kernel)
theorem rows639 : Fast.Chunk cfg 639 2 :=
  Fast.Band.valid (r:=8) (k:=24) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104

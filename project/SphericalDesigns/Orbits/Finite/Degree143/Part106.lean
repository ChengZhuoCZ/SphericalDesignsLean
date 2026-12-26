import SphericalDesigns.Orbits.Finite.Degree143.Inputs

namespace SphericalDesigns.Orbits.Degree143
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows635 : Fast.Chunk cfg 635 2 :=
  Fast.Band.valid (r:=13) (k:=24) (s:=2) (by decide +kernel)
theorem rows637 : Fast.Chunk cfg 637 2 :=
  Fast.Band.valid (r:=13) (k:=28) (s:=2) (by decide +kernel)
theorem rows639 : Fast.Chunk cfg 639 2 :=
  Fast.Band.valid (r:=13) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree143

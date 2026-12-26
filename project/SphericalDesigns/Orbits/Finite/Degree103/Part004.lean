import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows56 : Fast.Chunk cfg 56 5 :=
  Fast.Band.valid (r:=1) (k:=10) (s:=2) (by decide +kernel)
theorem rows61 : Fast.Chunk cfg 61 5 :=
  Fast.Band.valid (r:=1) (k:=20) (s:=2) (by decide +kernel)
theorem rows66 : Fast.Chunk cfg 66 5 :=
  Fast.Band.valid (r:=1) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103

import SphericalDesigns.Orbits.Finite.Degree081.Inputs

namespace SphericalDesigns.Orbits.Degree081
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows0 : Fast.Chunk cfg 0 5 :=
  Fast.Band.valid (r:=0) (k:=2) (s:=2) (by decide +kernel)
theorem rows5 : Fast.Chunk cfg 5 5 :=
  Fast.Band.valid (r:=0) (k:=12) (s:=2) (by decide +kernel)
theorem rows10 : Fast.Chunk cfg 10 5 :=
  Fast.Band.valid (r:=0) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree081

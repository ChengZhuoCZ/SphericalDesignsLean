import SphericalDesigns.Orbits.Finite.Degree137.Inputs

namespace SphericalDesigns.Orbits.Degree137
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows639 : Fast.Chunk cfg 639 1 :=
  Fast.Band.valid (r:=12) (k:=20) (s:=2) (by decide +kernel)
theorem rows640 : Fast.Chunk cfg 640 1 :=
  Fast.Band.valid (r:=12) (k:=22) (s:=2) (by decide +kernel)
theorem rows641 : Fast.Chunk cfg 641 1 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree137

import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows639 : Fast.Chunk cfg 639 1 :=
  Fast.Band.valid (r:=13) (k:=6) (s:=2) (by decide +kernel)
theorem rows640 : Fast.Chunk cfg 640 1 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows641 : Fast.Chunk cfg 641 1 :=
  Fast.Band.valid (r:=13) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

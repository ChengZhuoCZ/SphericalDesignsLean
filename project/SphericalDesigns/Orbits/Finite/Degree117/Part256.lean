import SphericalDesigns.Orbits.Finite.Degree117.Inputs

namespace SphericalDesigns.Orbits.Degree117
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows768 : Fast.Chunk cfg 768 1 :=
  Fast.Band.valid (r:=18) (k:=26) (s:=2) (by decide +kernel)
theorem rows769 : Fast.Chunk cfg 769 1 :=
  Fast.Band.valid (r:=18) (k:=28) (s:=2) (by decide +kernel)
theorem rows770 : Fast.Chunk cfg 770 1 :=
  Fast.Band.valid (r:=18) (k:=30) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree117

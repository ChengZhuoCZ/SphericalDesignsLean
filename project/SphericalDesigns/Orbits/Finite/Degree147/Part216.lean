import SphericalDesigns.Orbits.Finite.Degree147.Inputs

namespace SphericalDesigns.Orbits.Degree147
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows648 : Fast.Chunk cfg 648 1 :=
  Fast.Band.valid (r:=12) (k:=50) (s:=2) (by decide +kernel)
theorem rows649 : Fast.Chunk cfg 649 1 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows650 : Fast.Chunk cfg 650 1 :=
  Fast.Band.valid (r:=13) (k:=2) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree147

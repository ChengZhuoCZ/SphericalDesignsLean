import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows738 : Fast.Chunk cfg 738 1 :=
  Fast.Band.valid (r:=12) (k:=38) (s:=2) (by decide +kernel)
theorem rows739 : Fast.Chunk cfg 739 1 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=2) (by decide +kernel)
theorem rows740 : Fast.Chunk cfg 740 1 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

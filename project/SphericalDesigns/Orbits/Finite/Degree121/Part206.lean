import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 1 :=
  Fast.Band.valid (r:=12) (k:=38) (s:=2) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=12) (k:=40) (s:=2) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 1 :=
  Fast.Band.valid (r:=12) (k:=42) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121

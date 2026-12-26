import SphericalDesigns.Orbits.Finite.Degree106.Inputs

namespace SphericalDesigns.Orbits.Degree106
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 2 :=
  Fast.Band.valid (r:=7) (k:=38) (s:=1) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 2 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=1) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 2 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree106

import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 2 :=
  Fast.Band.valid (r:=14) (k:=20) (s:=2) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 2 :=
  Fast.Band.valid (r:=14) (k:=24) (s:=2) (by decide +kernel)
theorem rows622 : Fast.Chunk cfg 622 2 :=
  Fast.Band.valid (r:=14) (k:=28) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125

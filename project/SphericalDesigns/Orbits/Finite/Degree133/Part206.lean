import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows618 : Fast.Chunk cfg 618 1 :=
  Fast.Band.valid (r:=10) (k:=78) (s:=2) (by decide +kernel)
theorem rows619 : Fast.Chunk cfg 619 1 :=
  Fast.Band.valid (r:=10) (k:=80) (s:=2) (by decide +kernel)
theorem rows620 : Fast.Chunk cfg 620 1 :=
  Fast.Band.valid (r:=10) (k:=82) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133

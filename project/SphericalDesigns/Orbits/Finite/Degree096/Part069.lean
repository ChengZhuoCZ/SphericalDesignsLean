import SphericalDesigns.Orbits.Finite.Degree096.Inputs

namespace SphericalDesigns.Orbits.Degree096
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows612 : Fast.Chunk cfg 612 3 :=
  Fast.Band.valid (r:=10) (k:=3) (s:=1) (by decide +kernel)
theorem rows615 : Fast.Chunk cfg 615 3 :=
  Fast.Band.valid (r:=10) (k:=6) (s:=1) (by decide +kernel)
theorem rows618 : Fast.Chunk cfg 618 3 :=
  Fast.Band.valid (r:=10) (k:=9) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree096

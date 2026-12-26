import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows63 : Fast.Chunk cfg 63 7 :=
  Fast.Band.valid (r:=1) (k:=28) (s:=2) (by decide +kernel)
theorem rows70 : Fast.Chunk cfg 70 7 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=2) (by decide +kernel)
theorem rows77 : Fast.Chunk cfg 77 7 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099

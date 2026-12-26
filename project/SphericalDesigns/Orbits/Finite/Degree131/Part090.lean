import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows539 : Fast.Chunk cfg 539 2 :=
  Fast.Band.valid (r:=12) (k:=24) (s:=2) (by decide +kernel)
theorem rows541 : Fast.Chunk cfg 541 2 :=
  Fast.Band.valid (r:=12) (k:=28) (s:=2) (by decide +kernel)
theorem rows543 : Fast.Chunk cfg 543 2 :=
  Fast.Band.valid (r:=12) (k:=32) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131

import SphericalDesigns.Orbits.Finite.Degree131.Inputs

namespace SphericalDesigns.Orbits.Degree131
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows119 : Fast.Chunk cfg 119 2 :=
  Fast.Band.valid (r:=1) (k:=108) (s:=2) (by decide +kernel)
theorem rows121 : Fast.Chunk cfg 121 2 :=
  Fast.Band.valid (r:=1) (k:=112) (s:=2) (by decide +kernel)
theorem rows123 : Fast.Chunk cfg 123 2 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree131

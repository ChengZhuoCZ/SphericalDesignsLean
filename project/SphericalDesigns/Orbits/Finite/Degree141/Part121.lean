import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows363 : Fast.Chunk cfg 363 1 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=2) (by decide +kernel)
theorem rows364 : Fast.Chunk cfg 364 1 :=
  Fast.Band.valid (r:=5) (k:=60) (s:=2) (by decide +kernel)
theorem rows365 : Fast.Chunk cfg 365 1 :=
  Fast.Band.valid (r:=5) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141

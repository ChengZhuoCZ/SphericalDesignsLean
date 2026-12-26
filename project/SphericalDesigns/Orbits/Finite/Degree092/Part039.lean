import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows347 : Fast.Chunk cfg 347 3 :=
  Fast.Band.valid (r:=4) (k:=24) (s:=1) (by decide +kernel)
theorem rows350 : Fast.Chunk cfg 350 3 :=
  Fast.Band.valid (r:=4) (k:=27) (s:=1) (by decide +kernel)
theorem rows353 : Fast.Chunk cfg 353 3 :=
  Fast.Band.valid (r:=4) (k:=30) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092

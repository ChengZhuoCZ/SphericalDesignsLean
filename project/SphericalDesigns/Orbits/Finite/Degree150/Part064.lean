import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows192 : Fast.Chunk cfg 192 1 :=
  Fast.Band.valid (r:=1) (k:=42) (s:=1) (by decide +kernel)
theorem rows193 : Fast.Chunk cfg 193 1 :=
  Fast.Band.valid (r:=1) (k:=43) (s:=1) (by decide +kernel)
theorem rows194 : Fast.Chunk cfg 194 1 :=
  Fast.Band.valid (r:=1) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150

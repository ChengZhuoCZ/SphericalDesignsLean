import SphericalDesigns.Orbits.Finite.Degree144.Inputs

namespace SphericalDesigns.Orbits.Degree144
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows888 : Fast.Chunk cfg 888 1 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=1) (by decide +kernel)
theorem rows889 : Fast.Chunk cfg 889 1 :=
  Fast.Band.valid (r:=7) (k:=43) (s:=1) (by decide +kernel)
theorem rows890 : Fast.Chunk cfg 890 1 :=
  Fast.Band.valid (r:=7) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree144

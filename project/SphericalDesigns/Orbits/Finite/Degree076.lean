import SphericalDesigns.Orbits.Finite.Degree076.Part000
import SphericalDesigns.Orbits.Finite.Degree076.Part001
import SphericalDesigns.Orbits.Finite.Degree076.Part002
import SphericalDesigns.Orbits.Finite.Degree076.Part003
import SphericalDesigns.Orbits.Finite.Degree076.Part004
import SphericalDesigns.Orbits.Finite.Degree076.Part005
import SphericalDesigns.Orbits.Finite.Degree076.Part006
import SphericalDesigns.Orbits.Finite.Degree076.Part007
import SphericalDesigns.Orbits.Finite.Degree076.Part008
import SphericalDesigns.Orbits.Finite.Degree076.Part009
import SphericalDesigns.Orbits.Finite.Degree076.Part010
import SphericalDesigns.Orbits.Finite.Degree076.Part011
import SphericalDesigns.Orbits.Finite.Degree076.Part012
import SphericalDesigns.Orbits.Finite.Degree076.Part013
import SphericalDesigns.Orbits.Finite.Degree076.Part014
import SphericalDesigns.Orbits.Finite.Degree076.Part015
import SphericalDesigns.Orbits.Finite.Degree076.Part016
import SphericalDesigns.Orbits.Finite.Degree076.Part017
import SphericalDesigns.Orbits.Finite.Degree076.Part018
import SphericalDesigns.Orbits.Finite.Degree076.Part019
import SphericalDesigns.Orbits.Finite.Degree076.Part020
import SphericalDesigns.Orbits.Finite.Degree076.Part021
import SphericalDesigns.Orbits.Finite.Degree076.Part022
import SphericalDesigns.Orbits.Finite.Degree076.Part023
import SphericalDesigns.Orbits.Finite.Degree076.Part024

namespace SphericalDesigns.Orbits.Degree076
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 76 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows6) (Fast.combine rows12 rows18)) (Fast.combine (Fast.combine rows24 rows30) (Fast.combine rows36 (Fast.combine rows42 rows48)))) (Fast.combine (Fast.combine (Fast.combine rows54 rows60) (Fast.combine rows66 rows72)) (Fast.combine (Fast.combine rows76 rows82) (Fast.combine rows88 (Fast.combine rows94 rows100))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows106 rows112) (Fast.combine rows118 rows124)) (Fast.combine (Fast.combine rows130 rows136) (Fast.combine rows142 (Fast.combine rows145 rows151)))) (Fast.combine (Fast.combine (Fast.combine rows157 rows163) (Fast.combine rows169 rows175)) (Fast.combine (Fast.combine rows181 rows187) (Fast.combine rows193 (Fast.combine rows199 rows205)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows206 rows212) (Fast.combine rows218 rows224)) (Fast.combine (Fast.combine rows230 rows236) (Fast.combine rows242 (Fast.combine rows248 rows254)))) (Fast.combine (Fast.combine (Fast.combine rows259 rows265) (Fast.combine rows271 rows277)) (Fast.combine (Fast.combine rows283 rows289) (Fast.combine rows295 (Fast.combine rows301 rows304))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows310 rows316) (Fast.combine rows322 rows328)) (Fast.combine (Fast.combine rows334 rows340) (Fast.combine rows341 (Fast.combine rows347 rows353)))) (Fast.combine (Fast.combine (Fast.combine rows359 rows365) (Fast.combine rows370 (Fast.combine rows376 rows382))) (Fast.combine (Fast.combine rows388 rows391) (Fast.combine rows397 (Fast.combine rows403 rows404)))))))

end SphericalDesigns.Orbits.Degree076

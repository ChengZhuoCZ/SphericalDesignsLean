import SphericalDesigns.Orbits.Finite.Degree100.Part000
import SphericalDesigns.Orbits.Finite.Degree100.Part001
import SphericalDesigns.Orbits.Finite.Degree100.Part002
import SphericalDesigns.Orbits.Finite.Degree100.Part003
import SphericalDesigns.Orbits.Finite.Degree100.Part004
import SphericalDesigns.Orbits.Finite.Degree100.Part005
import SphericalDesigns.Orbits.Finite.Degree100.Part006
import SphericalDesigns.Orbits.Finite.Degree100.Part007
import SphericalDesigns.Orbits.Finite.Degree100.Part008
import SphericalDesigns.Orbits.Finite.Degree100.Part009
import SphericalDesigns.Orbits.Finite.Degree100.Part010
import SphericalDesigns.Orbits.Finite.Degree100.Part011
import SphericalDesigns.Orbits.Finite.Degree100.Part012
import SphericalDesigns.Orbits.Finite.Degree100.Part013
import SphericalDesigns.Orbits.Finite.Degree100.Part014
import SphericalDesigns.Orbits.Finite.Degree100.Part015
import SphericalDesigns.Orbits.Finite.Degree100.Part016
import SphericalDesigns.Orbits.Finite.Degree100.Part017
import SphericalDesigns.Orbits.Finite.Degree100.Part018
import SphericalDesigns.Orbits.Finite.Degree100.Part019
import SphericalDesigns.Orbits.Finite.Degree100.Part020
import SphericalDesigns.Orbits.Finite.Degree100.Part021
import SphericalDesigns.Orbits.Finite.Degree100.Part022
import SphericalDesigns.Orbits.Finite.Degree100.Part023
import SphericalDesigns.Orbits.Finite.Degree100.Part024
import SphericalDesigns.Orbits.Finite.Degree100.Part025
import SphericalDesigns.Orbits.Finite.Degree100.Part026
import SphericalDesigns.Orbits.Finite.Degree100.Part027
import SphericalDesigns.Orbits.Finite.Degree100.Part028
import SphericalDesigns.Orbits.Finite.Degree100.Part029
import SphericalDesigns.Orbits.Finite.Degree100.Part030
import SphericalDesigns.Orbits.Finite.Degree100.Part031
import SphericalDesigns.Orbits.Finite.Degree100.Part032
import SphericalDesigns.Orbits.Finite.Degree100.Part033
import SphericalDesigns.Orbits.Finite.Degree100.Part034
import SphericalDesigns.Orbits.Finite.Degree100.Part035
import SphericalDesigns.Orbits.Finite.Degree100.Part036
import SphericalDesigns.Orbits.Finite.Degree100.Part037
import SphericalDesigns.Orbits.Finite.Degree100.Part038
import SphericalDesigns.Orbits.Finite.Degree100.Part039
import SphericalDesigns.Orbits.Finite.Degree100.Part040
import SphericalDesigns.Orbits.Finite.Degree100.Part041
import SphericalDesigns.Orbits.Finite.Degree100.Part042
import SphericalDesigns.Orbits.Finite.Degree100.Part043
import SphericalDesigns.Orbits.Finite.Degree100.Part044
import SphericalDesigns.Orbits.Finite.Degree100.Part045
import SphericalDesigns.Orbits.Finite.Degree100.Part046
import SphericalDesigns.Orbits.Finite.Degree100.Part047
import SphericalDesigns.Orbits.Finite.Degree100.Part048
import SphericalDesigns.Orbits.Finite.Degree100.Part049
import SphericalDesigns.Orbits.Finite.Degree100.Part050
import SphericalDesigns.Orbits.Finite.Degree100.Part051
import SphericalDesigns.Orbits.Finite.Degree100.Part052
import SphericalDesigns.Orbits.Finite.Degree100.Part053
import SphericalDesigns.Orbits.Finite.Degree100.Part054
import SphericalDesigns.Orbits.Finite.Degree100.Part055
import SphericalDesigns.Orbits.Finite.Degree100.Part056
import SphericalDesigns.Orbits.Finite.Degree100.Part057
import SphericalDesigns.Orbits.Finite.Degree100.Part058
import SphericalDesigns.Orbits.Finite.Degree100.Part059
import SphericalDesigns.Orbits.Finite.Degree100.Part060
import SphericalDesigns.Orbits.Finite.Degree100.Part061
import SphericalDesigns.Orbits.Finite.Degree100.Part062
import SphericalDesigns.Orbits.Finite.Degree100.Part063

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 100 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 rows3) (Fast.combine rows6 (Fast.combine rows9 rows12))) (Fast.combine (Fast.combine rows15 (Fast.combine rows18 rows21)) (Fast.combine rows24 (Fast.combine rows27 rows30)))) (Fast.combine (Fast.combine (Fast.combine rows33 (Fast.combine rows36 rows39)) (Fast.combine rows42 (Fast.combine rows45 rows48))) (Fast.combine (Fast.combine rows51 (Fast.combine rows54 rows57)) (Fast.combine rows60 (Fast.combine rows63 rows66))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows69 (Fast.combine rows72 rows75)) (Fast.combine rows78 (Fast.combine rows81 rows84))) (Fast.combine (Fast.combine rows87 (Fast.combine rows90 rows93)) (Fast.combine rows96 (Fast.combine rows99 rows100)))) (Fast.combine (Fast.combine (Fast.combine rows103 (Fast.combine rows106 rows109)) (Fast.combine rows112 (Fast.combine rows115 rows118))) (Fast.combine (Fast.combine rows121 (Fast.combine rows124 rows127)) (Fast.combine rows130 (Fast.combine rows133 rows136)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows139 (Fast.combine rows142 rows145)) (Fast.combine rows148 (Fast.combine rows151 rows154))) (Fast.combine (Fast.combine rows157 (Fast.combine rows160 rows163)) (Fast.combine rows166 (Fast.combine rows169 rows172)))) (Fast.combine (Fast.combine (Fast.combine rows175 (Fast.combine rows178 rows181)) (Fast.combine rows184 (Fast.combine rows187 rows190))) (Fast.combine (Fast.combine rows191 (Fast.combine rows194 rows197)) (Fast.combine rows200 (Fast.combine rows203 rows206))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows209 (Fast.combine rows212 rows215)) (Fast.combine rows218 (Fast.combine rows221 rows224))) (Fast.combine (Fast.combine rows227 (Fast.combine rows230 rows233)) (Fast.combine rows236 (Fast.combine rows239 rows242)))) (Fast.combine (Fast.combine (Fast.combine rows245 (Fast.combine rows248 rows251)) (Fast.combine rows254 (Fast.combine rows257 rows260))) (Fast.combine (Fast.combine rows263 (Fast.combine rows266 rows269)) (Fast.combine rows272 (Fast.combine rows275 rows278))))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows281 (Fast.combine rows284 rows287)) (Fast.combine rows290 (Fast.combine rows293 rows296))) (Fast.combine (Fast.combine rows299 (Fast.combine rows302 rows305)) (Fast.combine rows308 (Fast.combine rows311 rows314)))) (Fast.combine (Fast.combine (Fast.combine rows317 (Fast.combine rows320 rows323)) (Fast.combine rows326 (Fast.combine rows329 rows332))) (Fast.combine (Fast.combine rows335 (Fast.combine rows338 rows341)) (Fast.combine rows343 (Fast.combine rows346 rows349))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows352 (Fast.combine rows355 rows358)) (Fast.combine rows361 (Fast.combine rows364 rows367))) (Fast.combine (Fast.combine rows370 (Fast.combine rows373 rows376)) (Fast.combine rows379 (Fast.combine rows382 rows385)))) (Fast.combine (Fast.combine (Fast.combine rows388 (Fast.combine rows391 rows394)) (Fast.combine rows397 (Fast.combine rows400 rows403))) (Fast.combine (Fast.combine rows404 (Fast.combine rows407 rows410)) (Fast.combine rows413 (Fast.combine rows416 rows419)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows422 (Fast.combine rows425 rows428)) (Fast.combine rows431 (Fast.combine rows434 rows437))) (Fast.combine (Fast.combine rows440 (Fast.combine rows443 rows446)) (Fast.combine rows449 (Fast.combine rows452 rows455)))) (Fast.combine (Fast.combine (Fast.combine rows458 (Fast.combine rows461 rows464)) (Fast.combine rows467 (Fast.combine rows470 rows473))) (Fast.combine (Fast.combine rows476 (Fast.combine rows479 rows482)) (Fast.combine rows485 (Fast.combine rows488 rows491))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows494 (Fast.combine rows496 rows499)) (Fast.combine rows502 (Fast.combine rows505 rows508))) (Fast.combine (Fast.combine rows511 (Fast.combine rows514 rows517)) (Fast.combine rows520 (Fast.combine rows523 rows526)))) (Fast.combine (Fast.combine (Fast.combine rows527 (Fast.combine rows530 rows533)) (Fast.combine rows536 (Fast.combine rows539 rows542))) (Fast.combine (Fast.combine rows545 (Fast.combine rows548 rows551)) (Fast.combine rows554 (Fast.combine rows557 rows559))))))))

end SphericalDesigns.Orbits.Degree100

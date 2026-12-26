import SphericalDesigns.Orbits.Finite.Degree111.Part000
import SphericalDesigns.Orbits.Finite.Degree111.Part001
import SphericalDesigns.Orbits.Finite.Degree111.Part002
import SphericalDesigns.Orbits.Finite.Degree111.Part003
import SphericalDesigns.Orbits.Finite.Degree111.Part004
import SphericalDesigns.Orbits.Finite.Degree111.Part005
import SphericalDesigns.Orbits.Finite.Degree111.Part006
import SphericalDesigns.Orbits.Finite.Degree111.Part007
import SphericalDesigns.Orbits.Finite.Degree111.Part008
import SphericalDesigns.Orbits.Finite.Degree111.Part009
import SphericalDesigns.Orbits.Finite.Degree111.Part010
import SphericalDesigns.Orbits.Finite.Degree111.Part011
import SphericalDesigns.Orbits.Finite.Degree111.Part012
import SphericalDesigns.Orbits.Finite.Degree111.Part013
import SphericalDesigns.Orbits.Finite.Degree111.Part014
import SphericalDesigns.Orbits.Finite.Degree111.Part015
import SphericalDesigns.Orbits.Finite.Degree111.Part016
import SphericalDesigns.Orbits.Finite.Degree111.Part017
import SphericalDesigns.Orbits.Finite.Degree111.Part018
import SphericalDesigns.Orbits.Finite.Degree111.Part019
import SphericalDesigns.Orbits.Finite.Degree111.Part020
import SphericalDesigns.Orbits.Finite.Degree111.Part021
import SphericalDesigns.Orbits.Finite.Degree111.Part022
import SphericalDesigns.Orbits.Finite.Degree111.Part023
import SphericalDesigns.Orbits.Finite.Degree111.Part024
import SphericalDesigns.Orbits.Finite.Degree111.Part025
import SphericalDesigns.Orbits.Finite.Degree111.Part026
import SphericalDesigns.Orbits.Finite.Degree111.Part027
import SphericalDesigns.Orbits.Finite.Degree111.Part028
import SphericalDesigns.Orbits.Finite.Degree111.Part029
import SphericalDesigns.Orbits.Finite.Degree111.Part030
import SphericalDesigns.Orbits.Finite.Degree111.Part031
import SphericalDesigns.Orbits.Finite.Degree111.Part032
import SphericalDesigns.Orbits.Finite.Degree111.Part033
import SphericalDesigns.Orbits.Finite.Degree111.Part034

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0


theorem design : HasSquareDesign 111 :=
  Fast.finish cfg geometry (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows0 (Fast.combine rows4 rows8)) (Fast.combine rows12 (Fast.combine rows16 rows20))) (Fast.combine (Fast.combine rows24 (Fast.combine rows28 rows32)) (Fast.combine (Fast.combine rows36 rows40) (Fast.combine rows44 rows48)))) (Fast.combine (Fast.combine (Fast.combine rows52 (Fast.combine rows55 rows59)) (Fast.combine rows63 (Fast.combine rows67 rows71))) (Fast.combine (Fast.combine rows75 (Fast.combine rows79 rows83)) (Fast.combine (Fast.combine rows87 rows91) (Fast.combine rows95 rows99))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows103 (Fast.combine rows107 rows111)) (Fast.combine rows115 (Fast.combine rows119 rows123))) (Fast.combine (Fast.combine rows127 (Fast.combine rows131 rows135)) (Fast.combine (Fast.combine rows139 rows143) (Fast.combine rows147 rows151)))) (Fast.combine (Fast.combine (Fast.combine rows155 (Fast.combine rows159 rows163)) (Fast.combine rows167 (Fast.combine rows171 rows175))) (Fast.combine (Fast.combine rows179 (Fast.combine rows183 rows187)) (Fast.combine (Fast.combine rows191 rows195) (Fast.combine rows199 rows203)))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows207 (Fast.combine rows211 rows215)) (Fast.combine rows219 (Fast.combine rows223 rows227))) (Fast.combine (Fast.combine rows231 (Fast.combine rows235 rows239)) (Fast.combine (Fast.combine rows243 rows247) (Fast.combine rows251 rows255)))) (Fast.combine (Fast.combine (Fast.combine rows259 (Fast.combine rows263 rows267)) (Fast.combine rows271 (Fast.combine rows275 rows279))) (Fast.combine (Fast.combine rows283 (Fast.combine rows287 rows291)) (Fast.combine (Fast.combine rows295 rows299) (Fast.combine rows303 rows307))))) (Fast.combine (Fast.combine (Fast.combine (Fast.combine rows311 (Fast.combine rows315 rows319)) (Fast.combine rows323 (Fast.combine rows327 rows331))) (Fast.combine (Fast.combine rows335 (Fast.combine rows339 rows343)) (Fast.combine (Fast.combine rows347 rows351) (Fast.combine rows355 rows359)))) (Fast.combine (Fast.combine (Fast.combine rows363 (Fast.combine rows367 rows371)) (Fast.combine (Fast.combine rows375 rows379) (Fast.combine rows383 rows387))) (Fast.combine (Fast.combine rows391 (Fast.combine rows395 rows399)) (Fast.combine (Fast.combine rows403 rows407) (Fast.combine rows411 rows415)))))))

end SphericalDesigns.Orbits.Degree111

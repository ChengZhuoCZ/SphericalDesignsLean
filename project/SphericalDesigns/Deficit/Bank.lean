import SphericalDesigns.Deficit.Tables.Q00
import SphericalDesigns.Deficit.Tables.Q01
import SphericalDesigns.Deficit.Tables.Q02
import SphericalDesigns.Deficit.Tables.Q03
import SphericalDesigns.Deficit.Tables.Q04
import SphericalDesigns.Deficit.Tables.Q05
import SphericalDesigns.Deficit.Tables.Q06
import SphericalDesigns.Deficit.Tables.Q07
import SphericalDesigns.Deficit.Tables.Q08
import SphericalDesigns.Deficit.Tables.Q09
import SphericalDesigns.Deficit.Tables.Q10
import SphericalDesigns.Deficit.Tables.Q11
import SphericalDesigns.Deficit.Tables.Q12
import SphericalDesigns.Deficit.Tables.Q13
import SphericalDesigns.Deficit.Tables.Q14
import SphericalDesigns.Deficit.Tables.Q15
import SphericalDesigns.Deficit.Tables.Q16
import SphericalDesigns.Deficit.Tables.Q17
import SphericalDesigns.Deficit.Tables.Q18
import SphericalDesigns.Deficit.Tables.Q19
import SphericalDesigns.Deficit.Tables.Q20
import SphericalDesigns.Deficit.Tables.Q21
import SphericalDesigns.Deficit.Tables.Q22
import SphericalDesigns.Deficit.Tables.Q23
import SphericalDesigns.Deficit.Tables.Q24
import SphericalDesigns.Deficit.Tables.Q25
import SphericalDesigns.Deficit.Tables.Q26
import SphericalDesigns.Deficit.Tables.Q27
import SphericalDesigns.Deficit.Tables.Q28
import SphericalDesigns.Deficit.Tables.Q29
import SphericalDesigns.Deficit.Tables.Q30
import SphericalDesigns.Deficit.Tables.Q31
import SphericalDesigns.Deficit.Tables.Q32
import SphericalDesigns.Deficit.Tables.Q33

namespace SphericalDesigns.Construction.Deficit
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def bank : List Cells := (Q00.table ++ (Q01.table ++ (Q02.table ++ (Q03.table ++ (Q04.table ++ (Q05.table ++ (Q06.table ++ (Q07.table ++ (Q08.table ++ (Q09.table ++ (Q10.table ++ (Q11.table ++ (Q12.table ++ (Q13.table ++ (Q14.table ++ (Q15.table ++ (Q16.table ++ (Q17.table ++ (Q18.table ++ (Q19.table ++ (Q20.table ++ (Q21.table ++ (Q22.table ++ (Q23.table ++ (Q24.table ++ (Q25.table ++ (Q26.table ++ (Q27.table ++ (Q28.table ++ (Q29.table ++ (Q30.table ++ (Q31.table ++ (Q32.table ++ (Q33.table))))))))))))))))))))))))))))))))))
theorem bank_ok : Correct bank 0 538 :=
  (join Q00.len Q00.good (join Q01.len Q01.good (join Q02.len Q02.good (join Q03.len Q03.good (join Q04.len Q04.good (join Q05.len Q05.good (join Q06.len Q06.good (join Q07.len Q07.good (join Q08.len Q08.good (join Q09.len Q09.good (join Q10.len Q10.good (join Q11.len Q11.good (join Q12.len Q12.good (join Q13.len Q13.good (join Q14.len Q14.good (join Q15.len Q15.good (join Q16.len Q16.good (join Q17.len Q17.good (join Q18.len Q18.good (join Q19.len Q19.good (join Q20.len Q20.good (join Q21.len Q21.good (join Q22.len Q22.good (join Q23.len Q23.good (join Q24.len Q24.good (join Q25.len Q25.good (join Q26.len Q26.good (join Q27.len Q27.good (join Q28.len Q28.good (join Q29.len Q29.good (join Q30.len Q30.good (join Q31.len Q31.good (join Q32.len Q32.good Q33.good)))))))))))))))))))))))))))))))))

end
end SphericalDesigns.Construction.Deficit

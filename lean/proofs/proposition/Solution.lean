import Target
import Batch1
import Batch15
import Batch19
import Batch21

theorem wishpool_solution : wishpool_target_prop := by
  intro i
  change Fin 21 at i
  fin_cases i
  · exact Yang.max1
  · exact Yang.max2
  · exact Yang.max3
  · exact Yang.max4
  · exact Yang.max5
  · exact Yang.max6
  · exact Yang.max7
  · exact Yang.max8
  · exact Yang.max9
  · exact Yang.max10
  · exact Yang.max11
  · exact Yang.max12
  · exact Yang.max13
  · exact Yang.max14
  · exact Yang.max15
  · exact Yang.max16
  · exact Yang.max17
  · exact Yang.max18
  · exact Yang.max19
  · exact Yang.max20
  · exact Yang.max21

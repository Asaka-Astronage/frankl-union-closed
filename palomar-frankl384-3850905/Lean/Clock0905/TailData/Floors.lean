module

public import Clock0905.TailData.Floor000
public import Clock0905.TailData.Floor001
public import Clock0905.TailData.Floor002
public import Clock0905.TailData.Floor003
public import Clock0905.TailData.Floor004
public import Clock0905.TailData.Floor005
public import Clock0905.TailData.Floor006
public import Clock0905.TailData.Floor007
public import Clock0905.TailData.Floor008
public import Clock0905.TailData.Floor009
public import Clock0905.TailData.Floor010
public import Clock0905.TailData.Floor011
public import Clock0905.TailData.Floor012
public import Clock0905.TailData.Floor013
public import Clock0905.TailData.Floor014
public import Clock0905.TailData.Floor015
public import Clock0905.TailData.Floor016
public import Clock0905.TailData.Floor017
public import Clock0905.TailData.Floor018
public import Clock0905.TailData.Floor019
public import Clock0905.TailData.Floor020
public import Clock0905.TailData.Floor021
public import Clock0905.TailData.Floor022
public import Clock0905.TailData.Floor023
public import Clock0905.TailData.Floor024
public import Clock0905.TailData.Floor025
public import Clock0905.TailData.Floor026
public import Clock0905.TailData.Floor027
public import Clock0905.TailData.Floor028
public import Clock0905.TailData.Floor029
public import Clock0905.TailData.Floor030
public import Clock0905.TailData.Floor031
public import Clock0905.TailData.Floor032
public import Clock0905.TailData.Floor033
public import Clock0905.TailData.Floor034
public import Clock0905.TailData.Floor035
public import Clock0905.TailData.Floor036
public import Clock0905.TailData.Floor037
public import Clock0905.TailData.Floor038
public import Clock0905.TailData.Floor039
public import Clock0905.TailData.Floor040
public import Clock0905.TailData.Floor041
public import Clock0905.TailData.Floor042
public import Clock0905.TailData.Floor043
public import Clock0905.TailData.Floor044
public import Clock0905.TailData.Floor045
public import Clock0905.TailData.Floor046
public import Clock0905.TailData.Floor047
public import Clock0905.TailData.Floor048
public import Clock0905.TailData.Floor049
public import Clock0905.TailData.Floor050
public import Clock0905.TailData.Floor051
public import Clock0905.TailData.Floor052
public import Clock0905.TailData.Floor053
public import Clock0905.TailData.Floor054
public import Clock0905.TailData.Floor055
public import Clock0905.TailData.Floor056
public import Clock0905.TailData.Floor057
public import Clock0905.TailData.Floor058
public import Clock0905.TailData.Floor059
public import Clock0905.TailData.Floor060
public import Clock0905.TailData.Floor061
public import Clock0905.TailData.Floor062
public import Clock0905.TailData.Floor063
public import Clock0905.TailData.Floor064
public import Clock0905.TailData.Floor065
public import Clock0905.TailData.Floor066
public import Clock0905.TailData.Floor067
public import Clock0905.TailData.Floor068
public import Clock0905.TailData.Floor069
public import Clock0905.TailData.Floor070
public import Clock0905.TailData.Floor071
public import Clock0905.TailData.Floor072
public import Clock0905.TailData.Floor073
public import Clock0905.TailData.Floor074
public import Clock0905.TailData.Floor075
public import Clock0905.TailData.Floor076
public import Clock0905.TailData.Floor077
public import Clock0905.TailData.Floor078
public import Clock0905.TailData.Floor079
public import Clock0905.TailData.Floor080
public import Clock0905.TailData.Floor081
public import Clock0905.TailData.Floor082
public import Clock0905.TailData.Floor083
public import Clock0905.TailData.Floor084
public import Clock0905.TailData.Floor085
public import Clock0905.TailData.Floor086
public import Clock0905.TailData.Floor087
public import Clock0905.TailData.Floor088
public import Clock0905.TailData.Floor089
public import Clock0905.TailData.Floor090
public import Clock0905.TailData.Floor091
public import Clock0905.TailData.Floor092
public import Clock0905.TailData.Floor093
public import Clock0905.TailData.Floor094
public import Clock0905.TailData.Floor095
public import Clock0905.TailData.Floor096
public import Clock0905.TailData.Floor097
public import Clock0905.TailData.Floor098
public import Clock0905.TailData.Floor099
public import Clock0905.TailData.Floor100
public import Clock0905.TailData.Floor101
public import Clock0905.TailData.Floor102
public import Clock0905.TailData.Floor103
public import Clock0905.TailData.Floor104
public import Clock0905.TailData.Floor105
public import Clock0905.TailData.Floor106
public import Clock0905.TailData.Floor107
public import Clock0905.TailData.Floor108
public import Clock0905.TailData.Floor109
public import Clock0905.TailData.Floor110
public import Clock0905.TailData.Floor111
public import Clock0905.TailData.Floor112
public import Clock0905.TailData.Floor113
public import Clock0905.TailData.Floor114
public import Clock0905.TailData.Floor115
public import Clock0905.TailData.Floor116
public import Clock0905.TailData.Floor117
public import Clock0905.TailData.Floor118
public import Clock0905.TailData.Floor119
public import Clock0905.TailData.Floor120
public import Clock0905.TailData.Floor121
public import Clock0905.TailData.Floor122
public import Clock0905.TailData.Columns
public import Clock0905.TailData.CommonRows

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem allFloors (b : Fin 123) (i : Fin 233) : columns[b].check columnAxes i (commonRows b)[i] = true := by
  fin_cases b
  · exact floor0 i
  · exact floor1 i
  · exact floor2 i
  · exact floor3 i
  · exact floor4 i
  · exact floor5 i
  · exact floor6 i
  · exact floor7 i
  · exact floor8 i
  · exact floor9 i
  · exact floor10 i
  · exact floor11 i
  · exact floor12 i
  · exact floor13 i
  · exact floor14 i
  · exact floor15 i
  · exact floor16 i
  · exact floor17 i
  · exact floor18 i
  · exact floor19 i
  · exact floor20 i
  · exact floor21 i
  · exact floor22 i
  · exact floor23 i
  · exact floor24 i
  · exact floor25 i
  · exact floor26 i
  · exact floor27 i
  · exact floor28 i
  · exact floor29 i
  · exact floor30 i
  · exact floor31 i
  · exact floor32 i
  · exact floor33 i
  · exact floor34 i
  · exact floor35 i
  · exact floor36 i
  · exact floor37 i
  · exact floor38 i
  · exact floor39 i
  · exact floor40 i
  · exact floor41 i
  · exact floor42 i
  · exact floor43 i
  · exact floor44 i
  · exact floor45 i
  · exact floor46 i
  · exact floor47 i
  · exact floor48 i
  · exact floor49 i
  · exact floor50 i
  · exact floor51 i
  · exact floor52 i
  · exact floor53 i
  · exact floor54 i
  · exact floor55 i
  · exact floor56 i
  · exact floor57 i
  · exact floor58 i
  · exact floor59 i
  · exact floor60 i
  · exact floor61 i
  · exact floor62 i
  · exact floor63 i
  · exact floor64 i
  · exact floor65 i
  · exact floor66 i
  · exact floor67 i
  · exact floor68 i
  · exact floor69 i
  · exact floor70 i
  · exact floor71 i
  · exact floor72 i
  · exact floor73 i
  · exact floor74 i
  · exact floor75 i
  · exact floor76 i
  · exact floor77 i
  · exact floor78 i
  · exact floor79 i
  · exact floor80 i
  · exact floor81 i
  · exact floor82 i
  · exact floor83 i
  · exact floor84 i
  · exact floor85 i
  · exact floor86 i
  · exact floor87 i
  · exact floor88 i
  · exact floor89 i
  · exact floor90 i
  · exact floor91 i
  · exact floor92 i
  · exact floor93 i
  · exact floor94 i
  · exact floor95 i
  · exact floor96 i
  · exact floor97 i
  · exact floor98 i
  · exact floor99 i
  · exact floor100 i
  · exact floor101 i
  · exact floor102 i
  · exact floor103 i
  · exact floor104 i
  · exact floor105 i
  · exact floor106 i
  · exact floor107 i
  · exact floor108 i
  · exact floor109 i
  · exact floor110 i
  · exact floor111 i
  · exact floor112 i
  · exact floor113 i
  · exact floor114 i
  · exact floor115 i
  · exact floor116 i
  · exact floor117 i
  · exact floor118 i
  · exact floor119 i
  · exact floor120 i
  · exact floor121 i
  · exact floor122 i

end Frankl.Clock0905.Data

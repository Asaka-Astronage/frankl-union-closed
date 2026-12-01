module

public import Clock0905.TailData.Cap00
public import Clock0905.TailData.Cap01
public import Clock0905.TailData.Cap02
public import Clock0905.TailData.Cap03
public import Clock0905.TailData.Cap04
public import Clock0905.TailData.Cap05
public import Clock0905.TailData.Cap06
public import Clock0905.TailData.Cap07
public import Clock0905.TailData.Cap08
public import Clock0905.TailData.Cap09
public import Clock0905.TailData.Cap10
public import Clock0905.TailData.Cap11
public import Clock0905.TailData.Cap12
public import Clock0905.TailData.Cap13
public import Clock0905.TailData.Cap14
public import Clock0905.TailData.Cap15
public import Clock0905.TailData.Cap16
public import Clock0905.TailData.Cap17
public import Clock0905.TailData.Cap18
public import Clock0905.TailData.Cap19
public import Clock0905.TailData.Cap20
public import Clock0905.TailData.Cap21
public import Clock0905.TailData.Cap22
public import Clock0905.TailData.Cap23
public import Clock0905.TailData.Cap24
public import Clock0905.TailData.Cap25
public import Clock0905.TailData.Cap26
public import Clock0905.TailData.Cap27
public import Clock0905.TailData.Cap28
public import Clock0905.TailData.Cap29
public import Clock0905.TailData.Cap30
public import Clock0905.TailData.Cap31
public import Clock0905.TailData.Cap32
public import Clock0905.TailData.Cap33
public import Clock0905.TailData.Cap34

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def capAt (i : Fin 233) : CapRecord := if i.val < 58 then emptyCap i else (if i.val < 145 then (if i.val < 101 then (if i.val < 79 then (if i.val < 68 then (if i.val < 63 then (if i.val < 60 then (if i.val < 59 then cap58 else cap59) else (if i.val < 61 then cap60 else (if i.val < 62 then cap61 else cap62))) else (if i.val < 65 then (if i.val < 64 then cap63 else cap64) else (if i.val < 66 then cap65 else (if i.val < 67 then cap66 else cap67)))) else (if i.val < 73 then (if i.val < 70 then (if i.val < 69 then cap68 else cap69) else (if i.val < 71 then cap70 else (if i.val < 72 then cap71 else cap72))) else (if i.val < 76 then (if i.val < 74 then cap73 else (if i.val < 75 then cap74 else cap75)) else (if i.val < 77 then cap76 else (if i.val < 78 then cap77 else cap78))))) else (if i.val < 90 then (if i.val < 84 then (if i.val < 81 then (if i.val < 80 then cap79 else cap80) else (if i.val < 82 then cap81 else (if i.val < 83 then cap82 else cap83))) else (if i.val < 87 then (if i.val < 85 then cap84 else (if i.val < 86 then cap85 else cap86)) else (if i.val < 88 then cap87 else (if i.val < 89 then cap88 else cap89)))) else (if i.val < 95 then (if i.val < 92 then (if i.val < 91 then cap90 else cap91) else (if i.val < 93 then cap92 else (if i.val < 94 then cap93 else cap94))) else (if i.val < 98 then (if i.val < 96 then cap95 else (if i.val < 97 then cap96 else cap97)) else (if i.val < 99 then cap98 else (if i.val < 100 then cap99 else cap100)))))) else (if i.val < 123 then (if i.val < 112 then (if i.val < 106 then (if i.val < 103 then (if i.val < 102 then cap101 else cap102) else (if i.val < 104 then cap103 else (if i.val < 105 then cap104 else cap105))) else (if i.val < 109 then (if i.val < 107 then cap106 else (if i.val < 108 then cap107 else cap108)) else (if i.val < 110 then cap109 else (if i.val < 111 then cap110 else cap111)))) else (if i.val < 117 then (if i.val < 114 then (if i.val < 113 then cap112 else cap113) else (if i.val < 115 then cap114 else (if i.val < 116 then cap115 else cap116))) else (if i.val < 120 then (if i.val < 118 then cap117 else (if i.val < 119 then cap118 else cap119)) else (if i.val < 121 then cap120 else (if i.val < 122 then cap121 else cap122))))) else (if i.val < 134 then (if i.val < 128 then (if i.val < 125 then (if i.val < 124 then cap123 else cap124) else (if i.val < 126 then cap125 else (if i.val < 127 then cap126 else cap127))) else (if i.val < 131 then (if i.val < 129 then cap128 else (if i.val < 130 then cap129 else cap130)) else (if i.val < 132 then cap131 else (if i.val < 133 then cap132 else cap133)))) else (if i.val < 139 then (if i.val < 136 then (if i.val < 135 then cap134 else cap135) else (if i.val < 137 then cap136 else (if i.val < 138 then cap137 else cap138))) else (if i.val < 142 then (if i.val < 140 then cap139 else (if i.val < 141 then cap140 else cap141)) else (if i.val < 143 then cap142 else (if i.val < 144 then cap143 else cap144))))))) else (if i.val < 189 then (if i.val < 167 then (if i.val < 156 then (if i.val < 150 then (if i.val < 147 then (if i.val < 146 then cap145 else cap146) else (if i.val < 148 then cap147 else (if i.val < 149 then cap148 else cap149))) else (if i.val < 153 then (if i.val < 151 then cap150 else (if i.val < 152 then cap151 else cap152)) else (if i.val < 154 then cap153 else (if i.val < 155 then cap154 else cap155)))) else (if i.val < 161 then (if i.val < 158 then (if i.val < 157 then cap156 else cap157) else (if i.val < 159 then cap158 else (if i.val < 160 then cap159 else cap160))) else (if i.val < 164 then (if i.val < 162 then cap161 else (if i.val < 163 then cap162 else cap163)) else (if i.val < 165 then cap164 else (if i.val < 166 then cap165 else cap166))))) else (if i.val < 178 then (if i.val < 172 then (if i.val < 169 then (if i.val < 168 then cap167 else cap168) else (if i.val < 170 then cap169 else (if i.val < 171 then cap170 else cap171))) else (if i.val < 175 then (if i.val < 173 then cap172 else (if i.val < 174 then cap173 else cap174)) else (if i.val < 176 then cap175 else (if i.val < 177 then cap176 else cap177)))) else (if i.val < 183 then (if i.val < 180 then (if i.val < 179 then cap178 else cap179) else (if i.val < 181 then cap180 else (if i.val < 182 then cap181 else cap182))) else (if i.val < 186 then (if i.val < 184 then cap183 else (if i.val < 185 then cap184 else cap185)) else (if i.val < 187 then cap186 else (if i.val < 188 then cap187 else cap188)))))) else (if i.val < 211 then (if i.val < 200 then (if i.val < 194 then (if i.val < 191 then (if i.val < 190 then cap189 else cap190) else (if i.val < 192 then cap191 else (if i.val < 193 then cap192 else cap193))) else (if i.val < 197 then (if i.val < 195 then cap194 else (if i.val < 196 then cap195 else cap196)) else (if i.val < 198 then cap197 else (if i.val < 199 then cap198 else cap199)))) else (if i.val < 205 then (if i.val < 202 then (if i.val < 201 then cap200 else cap201) else (if i.val < 203 then cap202 else (if i.val < 204 then cap203 else cap204))) else (if i.val < 208 then (if i.val < 206 then cap205 else (if i.val < 207 then cap206 else cap207)) else (if i.val < 209 then cap208 else (if i.val < 210 then cap209 else cap210))))) else (if i.val < 222 then (if i.val < 216 then (if i.val < 213 then (if i.val < 212 then cap211 else cap212) else (if i.val < 214 then cap213 else (if i.val < 215 then cap214 else cap215))) else (if i.val < 219 then (if i.val < 217 then cap216 else (if i.val < 218 then cap217 else cap218)) else (if i.val < 220 then cap219 else (if i.val < 221 then cap220 else cap221)))) else (if i.val < 227 then (if i.val < 224 then (if i.val < 223 then cap222 else cap223) else (if i.val < 225 then cap224 else (if i.val < 226 then cap225 else cap226))) else (if i.val < 230 then (if i.val < 228 then cap227 else (if i.val < 229 then cap228 else cap229)) else (if i.val < 231 then cap230 else (if i.val < 232 then cap231 else cap232))))))))
theorem cap_index : ∀ i : Fin 233, (capAt i).index = i := by decide +kernel

end Frankl.Clock0905.Data

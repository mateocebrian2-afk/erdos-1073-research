import EvenReflection1073
import Mathlib.Tactic.NormNum.Prime
namespace EvenReflection1073
set_option maxHeartbeats 0
set_option maxRecDepth 10000
theorem prime_2 : Nat.Prime 2 := by norm_num
theorem prime_3 : Nat.Prime 3 := by norm_num
theorem prime_5 : Nat.Prime 5 := by norm_num
theorem prime_7 : Nat.Prime 7 := by norm_num
theorem prime_11 : Nat.Prime 11 := by norm_num
theorem prime_13 : Nat.Prime 13 := by norm_num
theorem prime_17 : Nat.Prime 17 := by norm_num
theorem prime_19 : Nat.Prime 19 := by norm_num
theorem prime_23 : Nat.Prime 23 := by norm_num
theorem prime_29 : Nat.Prime 29 := by norm_num
theorem prime_31 : Nat.Prime 31 := by norm_num
theorem prime_37 : Nat.Prime 37 := by norm_num
theorem prime_41 : Nat.Prime 41 := by norm_num
theorem prime_43 : Nat.Prime 43 := by norm_num
theorem prime_47 : Nat.Prime 47 := by norm_num
theorem prime_53 : Nat.Prime 53 := by norm_num
theorem prime_59 : Nat.Prime 59 := by norm_num
theorem prime_61 : Nat.Prime 61 := by norm_num
theorem prime_67 : Nat.Prime 67 := by norm_num
theorem prime_71 : Nat.Prime 71 := by norm_num
theorem prime_73 : Nat.Prime 73 := by norm_num
theorem prime_83 : Nat.Prime 83 := by norm_num
theorem prime_89 : Nat.Prime 89 := by norm_num
theorem prime_97 : Nat.Prime 97 := by norm_num
theorem prime_101 : Nat.Prime 101 := by norm_num
theorem prime_103 : Nat.Prime 103 := by norm_num
theorem prime_113 : Nat.Prime 113 := by norm_num
theorem prime_127 : Nat.Prime 127 := by norm_num
theorem prime_131 : Nat.Prime 131 := by norm_num
theorem prime_137 : Nat.Prime 137 := by norm_num
theorem prime_139 : Nat.Prime 139 := by norm_num
theorem prime_151 : Nat.Prime 151 := by norm_num
theorem prime_157 : Nat.Prime 157 := by norm_num
theorem prime_163 : Nat.Prime 163 := by norm_num
theorem prime_167 : Nat.Prime 167 := by norm_num
theorem prime_173 : Nat.Prime 173 := by norm_num
theorem prime_181 : Nat.Prime 181 := by norm_num
theorem prime_193 : Nat.Prime 193 := by norm_num
theorem prime_197 : Nat.Prime 197 := by norm_num
theorem prime_199 : Nat.Prime 199 := by norm_num
theorem prime_211 : Nat.Prime 211 := by norm_num
theorem prime_227 : Nat.Prime 227 := by norm_num
theorem prime_229 : Nat.Prime 229 := by norm_num
theorem prime_239 : Nat.Prime 239 := by norm_num
theorem prime_277 : Nat.Prime 277 := by norm_num
theorem prime_281 : Nat.Prime 281 := by norm_num
theorem prime_311 : Nat.Prime 311 := by norm_num
theorem prime_347 : Nat.Prime 347 := by norm_num
theorem prime_367 : Nat.Prime 367 := by norm_num
theorem prime_401 : Nat.Prime 401 := by norm_num
theorem prime_431 : Nat.Prime 431 := by norm_num
theorem prime_443 : Nat.Prime 443 := by norm_num
theorem prime_449 : Nat.Prime 449 := by norm_num
theorem prime_499 : Nat.Prime 499 := by norm_num
theorem prime_509 : Nat.Prime 509 := by norm_num
theorem prime_521 : Nat.Prime 521 := by norm_num
theorem prime_523 : Nat.Prime 523 := by norm_num
theorem prime_547 : Nat.Prime 547 := by norm_num
theorem prime_577 : Nat.Prime 577 := by norm_num
theorem prime_601 : Nat.Prime 601 := by norm_num
theorem prime_631 : Nat.Prime 631 := by norm_num
theorem prime_661 : Nat.Prime 661 := by norm_num
theorem prime_701 : Nat.Prime 701 := by norm_num
theorem prime_761 : Nat.Prime 761 := by norm_num
theorem prime_769 : Nat.Prime 769 := by norm_num
theorem prime_787 : Nat.Prime 787 := by norm_num
theorem prime_853 : Nat.Prime 853 := by norm_num
theorem prime_883 : Nat.Prime 883 := by norm_num
theorem prime_911 : Nat.Prime 911 := by norm_num
theorem prime_919 : Nat.Prime 919 := by norm_num
theorem prime_967 : Nat.Prime 967 := by norm_num
theorem prime_1013 : Nat.Prime 1013 := by
  apply primeViaList 1013 3 [2,2,11,23]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_11
    · exact prime_23
  · exact power_eval 1013 3 1012 1 [false,false,true,false,true,true,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1013 3 506 1012 [false,true,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1013 3 506 1012 [false,true,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1013 3 92 122 [false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1013 3 44 586 [false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_1019 : Nat.Prime 1019 := by
  apply primeViaList 1019 2 [2,509]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_509
  · exact power_eval 1019 2 1018 1 [false,true,false,true,true,true,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 1019 2 509 1018 [true,false,true,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1019 2 2 4 [false,true] (by decide) (by decide) (by decide)
theorem prime_1109 : Nat.Prime 1109 := by
  apply primeViaList 1109 2 [2,2,277]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_277
  · exact power_eval 1109 2 1108 1 [false,false,true,false,true,false,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 1109 2 554 1108 [false,true,false,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1109 2 554 1108 [false,true,false,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1109 2 4 16 [false,false,true] (by decide) (by decide) (by decide)
theorem prime_1231 : Nat.Prime 1231 := by
  apply primeViaList 1231 3 [2,3,5,41]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_41
  · exact power_eval 1231 3 1230 1 [false,true,true,true,false,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1231 3 615 1230 [true,true,true,false,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231 3 410 126 [false,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231 3 246 401 [false,true,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231 3 30 1000 [false,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_1237 : Nat.Prime 1237 := by
  apply primeViaList 1237 2 [2,2,3,103]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_103
  · exact power_eval 1237 2 1236 1 [false,false,true,false,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1237 2 618 1236 [false,true,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1237 2 618 1236 [false,true,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1237 2 412 300 [false,false,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1237 2 12 385 [false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_1249 : Nat.Prime 1249 := by
  apply primeViaList 1249 7 [2,2,2,2,2,3,13]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_13
  · exact power_eval 1249 7 1248 1 [false,false,false,false,false,true,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1249 7 624 1248 [false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 624 1248 [false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 624 1248 [false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 624 1248 [false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 624 1248 [false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 416 1155 [false,false,false,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1249 7 96 994 [false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_1277 : Nat.Prime 1277 := by
  apply primeViaList 1277 2 [2,2,11,29]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_11
    · exact prime_29
  · exact power_eval 1277 2 1276 1 [false,false,true,true,true,true,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1277 2 638 1276 [false,true,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1277 2 638 1276 [false,true,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1277 2 116 135 [false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1277 2 44 964 [false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_1303 : Nat.Prime 1303 := by
  apply primeViaList 1303 6 [2,3,7,31]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_7
    · exact prime_31
  · exact power_eval 1303 6 1302 1 [false,true,true,false,true,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1303 6 651 1302 [true,true,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1303 6 434 1207 [false,true,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1303 6 186 426 [false,true,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1303 6 42 521 [false,true,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_1327 : Nat.Prime 1327 := by
  apply primeViaList 1327 3 [2,3,13,17]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_13
    · exact prime_17
  · exact power_eval 1327 3 1326 1 [false,true,true,true,false,true,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1327 3 663 1326 [true,true,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1327 3 442 347 [false,true,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1327 3 102 1215 [false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1327 3 78 1064 [false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_1747 : Nat.Prime 1747 := by
  apply primeViaList 1747 2 [2,3,3,97]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_97
  · exact power_eval 1747 2 1746 1 [false,true,false,false,true,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 1747 2 873 1746 [true,false,false,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1747 2 582 371 [false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1747 2 582 371 [false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1747 2 18 94 [false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_1753 : Nat.Prime 1753 := by
  apply primeViaList 1753 7 [2,2,2,3,73]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_73
  · exact power_eval 1753 7 1752 1 [false,false,false,true,true,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1753 7 876 1752 [false,false,true,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1753 7 876 1752 [false,false,true,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1753 7 876 1752 [false,false,true,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1753 7 584 1570 [false,false,false,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1753 7 24 348 [false,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_1823 : Nat.Prime 1823 := by
  apply primeViaList 1823 5 [2,911]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_911
  · exact power_eval 1823 5 1822 1 [false,true,true,true,true,false,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 1823 5 911 1822 [true,true,true,true,false,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1823 5 2 25 [false,true] (by decide) (by decide) (by decide)
theorem prime_1931 : Nat.Prime 1931 := by
  apply primeViaList 1931 2 [2,5,193]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_193
  · exact power_eval 1931 2 1930 1 [false,true,false,true,false,false,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 1931 2 965 1930 [true,false,true,false,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1931 2 386 1817 [false,true,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1931 2 10 1024 [false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_2161 : Nat.Prime 2161 := by
  apply primeViaList 2161 23 [2,2,2,2,3,3,3,5]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_5
  · exact power_eval 2161 23 2160 1 [false,false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2161 23 1080 2160 [false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 1080 2160 [false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 1080 2160 [false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 1080 2160 [false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 720 593 [false,false,false,false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 720 593 [false,false,false,false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 720 593 [false,false,false,false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2161 23 432 953 [false,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_2593 : Nat.Prime 2593 := by
  apply primeViaList 2593 7 [2,2,2,2,2,3,3,3,3]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_3
  · exact power_eval 2593 7 2592 1 [false,false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2593 7 1296 2592 [false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 1296 2592 [false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 1296 2592 [false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 1296 2592 [false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 1296 2592 [false,false,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 864 1137 [false,false,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 864 1137 [false,false,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 864 1137 [false,false,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2593 7 864 1137 [false,false,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_2609 : Nat.Prime 2609 := by
  apply primeViaList 2609 3 [2,2,2,2,163]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_163
  · exact power_eval 2609 3 2608 1 [false,false,false,false,true,true,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2609 3 1304 2608 [false,false,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2609 3 1304 2608 [false,false,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2609 3 1304 2608 [false,false,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2609 3 1304 2608 [false,false,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2609 3 16 830 [false,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_2671 : Nat.Prime 2671 := by
  apply primeViaList 2671 7 [2,3,5,89]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_89
  · exact power_eval 2671 7 2670 1 [false,true,true,true,false,true,true,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 2671 7 1335 2670 [true,true,true,false,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2671 7 890 2126 [false,true,false,true,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2671 7 534 1203 [false,true,true,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2671 7 30 850 [false,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_2689 : Nat.Prime 2689 := by
  apply primeViaList 2689 19 [2,2,2,2,2,2,2,3,7]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_7
  · exact power_eval 2689 19 2688 1 [false,false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 1344 2688 [false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 896 391 [false,false,false,false,false,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2689 19 384 749 [false,false,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_3863 : Nat.Prime 3863 := by
  apply primeViaList 3863 5 [2,1931]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_1931
  · exact power_eval 3863 5 3862 1 [false,true,true,false,true,false,false,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 3863 5 1931 3862 [true,true,false,true,false,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3863 5 2 25 [false,true] (by decide) (by decide) (by decide)
theorem prime_4231 : Nat.Prime 4231 := by
  apply primeViaList 4231 3 [2,3,3,5,47]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_5
    · exact prime_47
  · exact power_eval 4231 3 4230 1 [false,true,true,false,false,false,false,true,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4231 3 2115 4230 [true,true,false,false,false,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4231 3 1410 3610 [false,true,false,false,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4231 3 1410 3610 [false,true,false,false,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4231 3 846 2242 [false,true,true,true,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4231 3 90 554 [false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_4957 : Nat.Prime 4957 := by
  apply primeViaList 4957 2 [2,2,3,7,59]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_7
    · exact prime_59
  · exact power_eval 4957 2 4956 1 [false,false,true,true,true,false,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4957 2 2478 4956 [false,true,true,true,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4957 2 2478 4956 [false,true,true,true,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4957 2 1652 2674 [false,false,true,false,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4957 2 708 2695 [false,false,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4957 2 84 2577 [false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_5477 : Nat.Prime 5477 := by
  apply primeViaList 5477 2 [2,2,37,37]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_37
    · exact prime_37
  · exact power_eval 5477 2 5476 1 [false,false,true,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 5477 2 2738 5476 [false,true,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5477 2 2738 5476 [false,true,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5477 2 148 4191 [false,false,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5477 2 148 4191 [false,false,true,false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_6043 : Nat.Prime 6043 := by
  apply primeViaList 6043 5 [2,3,19,53]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_19
    · exact prime_53
  · exact power_eval 6043 5 6042 1 [false,true,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 6043 5 3021 6042 [true,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6043 5 2014 1715 [false,true,true,true,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6043 5 318 5540 [false,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6043 5 114 5017 [false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_6089 : Nat.Prime 6089 := by
  apply primeViaList 6089 3 [2,2,2,761]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_761
  · exact power_eval 6089 3 6088 1 [false,false,false,true,false,false,true,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 6089 3 3044 6088 [false,false,true,false,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6089 3 3044 6088 [false,false,true,false,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6089 3 3044 6088 [false,false,true,false,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6089 3 8 472 [false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_6133 : Nat.Prime 6133 := by
  apply primeViaList 6133 5 [2,2,3,7,73]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_7
    · exact prime_73
  · exact power_eval 6133 5 6132 1 [false,false,true,false,true,true,true,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 6133 5 3066 6132 [false,true,false,true,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6133 5 3066 6132 [false,true,false,true,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6133 5 2044 5183 [false,false,true,true,true,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6133 5 876 1690 [false,false,true,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6133 5 84 3777 [false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_6563 : Nat.Prime 6563 := by
  apply primeViaList 6563 5 [2,17,193]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_17
    · exact prime_193
  · exact power_eval 6563 5 6562 1 [false,true,false,false,false,true,false,true,true,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 6563 5 3281 6562 [true,false,false,false,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6563 5 386 1950 [false,true,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 6563 5 34 5865 [false,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_7573 : Nat.Prime 7573 := by
  apply primeViaList 7573 2 [2,2,3,631]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_631
  · exact power_eval 7573 2 7572 1 [false,false,true,false,true,false,false,true,true,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 7573 2 3786 7572 [false,true,false,true,false,false,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 7573 2 3786 7572 [false,true,false,true,false,false,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 7573 2 2524 5515 [false,false,true,true,true,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 7573 2 12 4096 [false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_8369 : Nat.Prime 8369 := by
  apply primeViaList 8369 3 [2,2,2,2,523]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_523
  · exact power_eval 8369 3 8368 1 [false,false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 8369 3 4184 8368 [false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8369 3 4184 8368 [false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8369 3 4184 8368 [false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8369 3 4184 8368 [false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8369 3 16 4954 [false,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_8431 : Nat.Prime 8431 := by
  apply primeViaList 8431 3 [2,3,5,281]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_281
  · exact power_eval 8431 3 8430 1 [false,true,true,true,false,true,true,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 8431 3 4215 8430 [true,true,true,false,true,true,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8431 3 2810 6283 [false,true,false,true,true,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8431 3 1686 2128 [false,true,true,false,true,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8431 3 30 7475 [false,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_14669 : Nat.Prime 14669 := by
  apply primeViaList 14669 2 [2,2,19,193]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_19
    · exact prime_193
  · exact power_eval 14669 2 14668 1 [false,false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 14669 2 7334 14668 [false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14669 2 7334 14668 [false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14669 2 772 9189 [false,false,true,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14669 2 76 1513 [false,false,true,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_22159 : Nat.Prime 22159 := by
  apply primeViaList 22159 6 [2,3,3,1231]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_1231
  · exact power_eval 22159 6 22158 1 [false,true,true,true,false,false,false,true,false,true,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 22159 6 11079 22158 [true,true,true,false,false,false,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 22159 6 7386 18639 [false,true,false,true,true,false,true,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 22159 6 7386 18639 [false,true,false,true,true,false,true,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 22159 6 18 8176 [false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_26891 : Nat.Prime 26891 := by
  apply primeViaList 26891 6 [2,5,2689]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_2689
  · exact power_eval 26891 6 26890 1 [false,true,false,true,false,false,false,false,true,false,false,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 26891 6 13445 26890 [true,false,true,false,false,false,false,true,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 26891 6 5378 11850 [false,true,false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 26891 6 10 15208 [false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_30649 : Nat.Prime 30649 := by
  apply primeViaList 30649 7 [2,2,2,3,1277]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_1277
  · exact power_eval 30649 7 30648 1 [false,false,false,true,true,true,false,true,true,true,true,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 30649 7 15324 30648 [false,false,true,true,true,false,true,true,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 30649 7 15324 30648 [false,false,true,true,true,false,true,true,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 30649 7 15324 30648 [false,false,true,true,true,false,true,true,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 30649 7 10216 14750 [false,false,false,true,false,true,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 30649 7 24 13399 [false,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_36721 : Nat.Prime 36721 := by
  apply primeViaList 36721 37 [2,2,2,2,3,3,3,5,17]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_5
    · exact prime_17
  · exact power_eval 36721 37 36720 1 [false,false,false,false,true,true,true,false,true,true,true,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 36721 37 18360 36720 [false,false,false,true,true,true,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 18360 36720 [false,false,false,true,true,true,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 18360 36720 [false,false,false,true,true,true,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 18360 36720 [false,false,false,true,true,true,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 12240 5815 [false,false,false,false,true,false,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 12240 5815 [false,false,false,false,true,false,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 12240 5815 [false,false,false,false,true,false,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 7344 23968 [false,false,false,false,true,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 36721 37 2160 29429 [false,false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_49391 : Nat.Prime 49391 := by
  apply primeViaList 49391 11 [2,5,11,449]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_11
    · exact prime_449
  · exact power_eval 49391 11 49390 1 [false,true,true,true,false,true,true,true,false,false,false,false,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 49391 11 24695 49390 [true,true,true,false,true,true,true,false,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 49391 11 9878 13542 [false,true,true,false,true,false,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 49391 11 4490 14096 [false,true,false,true,false,false,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 49391 11 110 37371 [false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_75659 : Nat.Prime 75659 := by
  apply primeViaList 75659 2 [2,11,19,181]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_11
    · exact prime_19
    · exact prime_181
  · exact power_eval 75659 2 75658 1 [false,true,false,true,false,false,false,true,true,true,true,false,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 75659 2 37829 75658 [true,false,true,false,false,false,true,true,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 75659 2 6878 46282 [false,true,true,true,true,false,true,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 75659 2 3982 24867 [false,true,true,true,false,false,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 75659 2 418 73314 [false,true,false,false,false,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_89227 : Nat.Prime 89227 := by
  apply primeViaList 89227 3 [2,3,3,4957]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_4957
  · exact power_eval 89227 3 89226 1 [false,true,false,true,false,false,false,true,false,false,true,true,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 89227 3 44613 89226 [true,false,true,false,false,false,true,false,false,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 89227 3 29742 28792 [false,true,true,true,false,true,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 89227 3 29742 28792 [false,true,true,true,false,true,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 89227 3 18 86082 [false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_95143 : Nat.Prime 95143 := by
  apply primeViaList 95143 3 [2,3,101,157]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_101
    · exact prime_157
  · exact power_eval 95143 3 95142 1 [false,true,true,false,false,true,false,true,true,true,false,false,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 95143 3 47571 95142 [true,true,false,false,true,false,true,true,true,false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 95143 3 31714 40583 [false,true,false,false,false,true,true,true,true,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 95143 3 942 56445 [false,true,true,true,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 95143 3 606 74455 [false,true,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_117353 : Nat.Prime 117353 := by
  apply primeViaList 117353 3 [2,2,2,14669]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_14669
  · exact power_eval 117353 3 117352 1 [false,false,false,true,false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 117353 3 58676 117352 [false,false,true,false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 117353 3 58676 117352 [false,false,true,false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 117353 3 58676 117352 [false,false,true,false,true,true,false,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 117353 3 8 6561 [false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_165437 : Nat.Prime 165437 := by
  apply primeViaList 165437 2 [2,2,59,701]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_59
    · exact prime_701
  · exact power_eval 165437 2 165436 1 [false,false,true,true,true,true,false,false,false,true,true,false,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 165437 2 82718 165436 [false,true,true,true,true,false,false,false,true,true,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 165437 2 82718 165436 [false,true,true,true,true,false,false,false,true,true,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 165437 2 2804 140869 [false,false,true,false,true,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 165437 2 236 11881 [false,false,true,true,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_167329 : Nat.Prime 167329 := by
  apply primeViaList 167329 19 [2,2,2,2,2,3,3,7,83]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_7
    · exact prime_83
  · exact power_eval 167329 19 167328 1 [false,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 167329 19 83664 167328 [false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 83664 167328 [false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 83664 167328 [false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 83664 167328 [false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 83664 167328 [false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 55776 62799 [false,false,false,false,false,true,true,true,true,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 55776 62799 [false,false,false,false,false,true,true,true,true,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 23904 114058 [false,false,false,false,false,true,true,false,true,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167329 19 2016 81822 [false,false,false,false,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_167381 : Nat.Prime 167381 := by
  apply primeViaList 167381 3 [2,2,5,8369]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_5
    · exact prime_8369
  · exact power_eval 167381 3 167380 1 [false,false,true,false,true,false,true,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 167381 3 83690 167380 [false,true,false,true,false,true,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167381 3 83690 167380 [false,true,false,true,false,true,true,true,false,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167381 3 33476 13289 [false,false,true,false,false,false,true,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 167381 3 20 70790 [false,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_234907 : Nat.Prime 234907 := by
  apply primeViaList 234907 7 [2,3,7,7,17,47]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_7
    · exact prime_7
    · exact prime_17
    · exact prime_47
  · exact power_eval 234907 7 234906 1 [false,true,false,true,true,false,false,true,true,false,true,false,true,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 234907 7 117453 234906 [true,false,true,true,false,false,true,true,false,true,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 234907 7 78302 70939 [false,true,true,true,true,false,true,true,true,false,false,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 234907 7 33558 121135 [false,true,true,false,true,false,false,false,true,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 234907 7 33558 121135 [false,true,true,false,true,false,false,false,true,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 234907 7 13818 88203 [false,true,false,true,true,true,true,true,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 234907 7 4998 193708 [false,true,true,false,false,false,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_262747 : Nat.Prime 262747 := by
  apply primeViaList 262747 2 [2,3,3,11,1327]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_11
    · exact prime_1327
  · exact power_eval 262747 2 262746 1 [false,true,false,true,true,false,true,false,false,true,false,false,false,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 262747 2 131373 262746 [true,false,true,true,false,true,false,false,true,false,false,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262747 2 87582 238907 [false,true,true,true,true,false,false,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262747 2 87582 238907 [false,true,true,true,true,false,false,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262747 2 23886 167880 [false,true,true,true,false,false,true,false,true,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262747 2 198 220720 [false,true,true,false,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_262819 : Nat.Prime 262819 := by
  apply primeViaList 262819 7 [2,3,3,3,31,157]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_31
    · exact prime_157
  · exact power_eval 262819 7 262818 1 [false,true,false,false,false,true,false,true,false,true,false,false,false,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 262819 7 131409 262818 [true,false,false,false,true,false,true,false,true,false,false,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262819 7 87606 61341 [false,true,true,false,true,true,false,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262819 7 87606 61341 [false,true,true,false,true,true,false,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262819 7 87606 61341 [false,true,true,false,true,true,false,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262819 7 8478 175179 [false,true,true,true,true,false,false,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 262819 7 1674 81219 [false,true,false,true,false,false,false,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_288773 : Nat.Prime 288773 := by
  apply primeViaList 288773 2 [2,2,11,6563]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_11
    · exact prime_6563
  · exact power_eval 288773 2 288772 1 [false,false,true,false,false,false,false,false,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 288773 2 144386 288772 [false,true,false,false,false,false,false,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 288773 2 144386 288772 [false,true,false,false,false,false,false,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 288773 2 26252 30070 [false,false,true,true,false,false,false,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 288773 2 44 27425 [false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_345791 : Nat.Prime 345791 := by
  apply primeViaList 345791 17 [2,5,151,229]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_151
    · exact prime_229
  · exact power_eval 345791 17 345790 1 [false,true,true,true,true,true,false,true,false,true,true,false,false,false,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 345791 17 172895 345790 [true,true,true,true,true,false,true,false,true,true,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 345791 17 69158 310383 [false,true,true,false,false,true,false,false,false,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 345791 17 2290 299297 [false,true,false,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 345791 17 1510 67259 [false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_377353 : Nat.Prime 377353 := by
  apply primeViaList 377353 5 [2,2,2,3,3,3,1747]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_1747
  · exact power_eval 377353 5 377352 1 [false,false,false,true,false,false,false,false,false,true,false,false,false,false,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 377353 5 188676 377352 [false,false,true,false,false,false,false,false,true,false,false,false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 188676 377352 [false,false,true,false,false,false,false,false,true,false,false,false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 188676 377352 [false,false,true,false,false,false,false,false,true,false,false,false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 125784 122413 [false,false,false,true,true,false,true,false,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 125784 122413 [false,false,false,true,true,false,true,false,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 125784 122413 [false,false,false,true,true,false,true,false,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 377353 5 216 217272 [false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_577547 : Nat.Prime 577547 := by
  apply primeViaList 577547 2 [2,288773]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_288773
  · exact power_eval 577547 2 577546 1 [false,true,false,true,false,false,false,false,false,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 577547 2 288773 577546 [true,false,true,false,false,false,false,false,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 577547 2 2 4 [false,true] (by decide) (by decide) (by decide)
theorem prime_635333 : Nat.Prime 635333 := by
  apply primeViaList 635333 2 [2,2,29,5477]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_29
    · exact prime_5477
  · exact power_eval 635333 2 635332 1 [false,false,true,false,false,false,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 635333 2 317666 635332 [false,true,false,false,false,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 635333 2 317666 635332 [false,true,false,false,false,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 635333 2 21908 501138 [false,false,true,false,true,false,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 635333 2 116 298847 [false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_992623 : Nat.Prime 992623 := by
  apply primeViaList 992623 3 [2,3,165437]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_165437
  · exact power_eval 992623 3 992622 1 [false,true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 992623 3 496311 992622 [true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 992623 3 330874 314439 [false,true,false,true,true,true,true,false,false,false,true,true,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 992623 3 6 729 [false,true,true] (by decide) (by decide) (by decide)
theorem prime_1069199 : Nat.Prime 1069199 := by
  apply primeViaList 1069199 29 [2,13,17,41,59]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_13
    · exact prime_17
    · exact prime_41
    · exact prime_59
  · exact power_eval 1069199 29 1069198 1 [false,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1069199 29 534599 1069198 [true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1069199 29 82246 254899 [false,true,true,false,false,false,true,false,true,false,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1069199 29 62894 379093 [false,true,true,true,false,true,false,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1069199 29 26078 587616 [false,true,true,true,true,false,true,true,true,false,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1069199 29 18122 486780 [false,true,false,true,false,false,true,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_1231771 : Nat.Prime 1231771 := by
  apply primeViaList 1231771 2 [2,3,5,19,2161]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_19
    · exact prime_2161
  · exact power_eval 1231771 2 1231770 1 [false,true,false,true,true,false,false,true,true,true,false,true,false,false,true,true,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1231771 2 615885 1231770 [true,false,true,true,false,false,true,true,true,false,true,false,false,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231771 2 410590 915490 [false,true,true,true,true,false,true,true,true,true,false,false,false,false,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231771 2 246354 153487 [false,true,false,false,true,false,true,false,false,true,false,false,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231771 2 64830 787795 [false,true,true,true,true,true,false,false,true,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1231771 2 570 296068 [false,true,false,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_1270667 : Nat.Prime 1270667 := by
  apply primeViaList 1270667 2 [2,635333]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_635333
  · exact power_eval 1270667 2 1270666 1 [false,true,false,true,false,false,false,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 1270667 2 635333 1270666 [true,false,true,false,false,false,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1270667 2 2 4 [false,true] (by decide) (by decide) (by decide)
theorem prime_1270747 : Nat.Prime 1270747 := by
  apply primeViaList 1270747 2 [2,3,3,227,311]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_227
    · exact prime_311
  · exact power_eval 1270747 2 1270746 1 [false,true,false,true,true,false,true,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1270747 2 635373 1270746 [true,false,true,true,false,true,true,true,true,false,false,false,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1270747 2 423582 1061872 [false,true,true,true,true,false,false,true,false,true,true,false,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1270747 2 423582 1061872 [false,true,true,true,true,false,false,true,false,true,true,false,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1270747 2 5598 824287 [false,true,true,true,true,false,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1270747 2 4086 542577 [false,true,true,false,true,true,true,true,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_1682951 : Nat.Prime 1682951 := by
  apply primeViaList 1682951 7 [2,5,5,97,347]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_5
    · exact prime_97
    · exact prime_347
  · exact power_eval 1682951 7 1682950 1 [false,true,true,false,false,false,false,false,false,true,true,true,false,true,false,true,true,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1682951 7 841475 1682950 [true,true,false,false,false,false,false,false,true,true,true,false,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1682951 7 336590 999571 [false,true,true,true,false,false,true,true,false,true,false,false,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1682951 7 336590 999571 [false,true,true,true,false,false,true,true,false,true,false,false,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1682951 7 17350 386953 [false,true,true,false,false,false,true,true,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1682951 7 4850 304307 [false,true,false,false,true,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_2097499 : Nat.Prime 2097499 := by
  apply primeViaList 2097499 2 [2,3,13,26891]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_13
    · exact prime_26891
  · exact power_eval 2097499 2 2097498 1 [false,true,false,true,true,false,true,false,true,false,false,false,false,false,false,false,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 2097499 2 1048749 2097498 [true,false,true,true,false,true,false,true,false,false,false,false,false,false,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2097499 2 699166 478235 [false,true,true,true,true,false,false,false,true,true,false,true,false,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2097499 2 161346 1455746 [false,true,false,false,false,false,true,false,false,true,true,false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2097499 2 78 956901 [false,true,true,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_2138399 : Nat.Prime 2138399 := by
  apply primeViaList 2138399 7 [2,1069199]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_1069199
  · exact power_eval 2138399 7 2138398 1 [false,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 2138399 7 1069199 2138398 [true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2138399 7 2 49 [false,true] (by decide) (by decide) (by decide)
theorem prime_2311667 : Nat.Prime 2311667 := by
  apply primeViaList 2311667 2 [2,7,163,1013]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_7
    · exact prime_163
    · exact prime_1013
  · exact power_eval 2311667 2 2311666 1 [false,true,false,false,true,true,true,true,true,false,true,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 2311667 2 1155833 2311666 [true,false,false,true,true,true,true,true,false,true,false,false,false,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2311667 2 330238 2050223 [false,true,true,true,true,true,true,true,true,false,false,true,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2311667 2 14182 821968 [false,true,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2311667 2 2282 1081527 [false,true,false,true,false,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_2489999 : Nat.Prime 2489999 := by
  apply primeViaList 2489999 7 [2,7,29,6133]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_7
    · exact prime_29
    · exact prime_6133
  · exact power_eval 2489999 7 2489998 1 [false,true,true,true,false,false,false,true,false,true,true,true,true,true,true,true,true,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 2489999 7 1244999 2489998 [true,true,true,false,false,false,true,false,true,true,true,true,true,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2489999 7 355714 1888693 [false,true,false,false,false,false,false,true,true,false,true,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2489999 7 85862 1036863 [false,true,true,false,false,true,true,false,true,true,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2489999 7 406 1269396 [false,true,true,false,true,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_3970493 : Nat.Prime 3970493 := by
  apply primeViaList 3970493 2 [2,2,992623]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_992623
  · exact power_eval 3970493 2 3970492 1 [false,false,true,true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 3970493 2 1985246 3970492 [false,true,true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3970493 2 1985246 3970492 [false,true,true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3970493 2 4 16 [false,false,true] (by decide) (by decide) (by decide)
theorem prime_4276799 : Nat.Prime 4276799 := by
  apply primeViaList 4276799 7 [2,2138399]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_2138399
  · exact power_eval 4276799 7 4276798 1 [false,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 4276799 7 2138399 4276798 [true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4276799 7 2 49 [false,true] (by decide) (by decide) (by decide)
theorem prime_4518883 : Nat.Prime 4518883 := by
  apply primeViaList 4518883 2 [2,3,3,3,67,1249]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_67
    · exact prime_1249
  · exact power_eval 4518883 2 4518882 1 [false,true,false,false,false,true,true,true,true,true,false,false,true,true,true,true,false,false,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4518883 2 2259441 4518882 [true,false,false,false,true,true,true,true,true,false,false,true,true,true,true,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4518883 2 1506294 1161779 [false,true,true,false,true,true,true,true,true,true,false,true,true,true,true,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4518883 2 1506294 1161779 [false,true,true,false,true,true,true,true,true,true,false,true,true,true,true,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4518883 2 1506294 1161779 [false,true,true,false,true,true,true,true,true,true,false,true,true,true,true,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4518883 2 67446 2592834 [false,true,true,false,true,true,true,false,true,true,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4518883 2 3618 138620 [false,true,false,false,false,true,false,false,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_4979999 : Nat.Prime 4979999 := by
  apply primeViaList 4979999 13 [2,2489999]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_2489999
  · exact power_eval 4979999 13 4979998 1 [false,true,true,true,true,false,false,false,true,false,true,true,true,true,true,true,true,true,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 4979999 13 2489999 4979998 [true,true,true,true,false,false,false,true,false,true,true,true,true,true,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4979999 13 2 169 [false,true] (by decide) (by decide) (by decide)
theorem prime_8553599 : Nat.Prime 8553599 := by
  apply primeViaList 8553599 13 [2,4276799]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_4276799
  · exact power_eval 8553599 13 8553598 1 [false,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 8553599 13 4276799 8553598 [true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 8553599 13 2 169 [false,true] (by decide) (by decide) (by decide)
theorem prime_17107199 : Nat.Prime 17107199 := by
  apply primeViaList 17107199 7 [2,8553599]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_8553599
  · exact power_eval 17107199 7 17107198 1 [false,true,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 17107199 7 8553599 17107198 [true,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 17107199 7 2 49 [false,true] (by decide) (by decide) (by decide)
theorem prime_23822959 : Nat.Prime 23822959 := by
  apply primeViaList 23822959 3 [2,3,3970493]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3970493
  · exact power_eval 23822959 3 23822958 1 [false,true,true,true,false,true,true,false,false,true,false,false,false,false,false,true,true,true,false,true,false,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 23822959 3 11911479 23822958 [true,true,true,false,true,true,false,false,true,false,false,false,false,false,true,true,true,false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 23822959 3 7940986 19360948 [false,true,false,true,true,true,true,false,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 23822959 3 6 729 [false,true,true] (by decide) (by decide) (by decide)
theorem prime_24751351 : Nat.Prime 24751351 := by
  apply primeViaList 24751351 6 [2,3,3,5,5,13,4231]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_5
    · exact prime_5
    · exact prime_13
    · exact prime_4231
  · exact power_eval 24751351 6 24751350 1 [false,true,true,false,true,true,true,true,false,false,true,true,false,true,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 24751351 6 12375675 24751350 [true,true,false,true,true,true,true,false,false,true,true,false,true,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 8250450 21103543 [false,true,false,false,true,false,true,false,false,false,true,false,false,true,true,true,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 8250450 21103543 [false,true,false,false,true,false,true,false,false,false,true,false,false,true,true,true,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 4950270 6124127 [false,true,true,true,true,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 4950270 6124127 [false,true,true,true,true,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 1903950 22817543 [false,true,true,true,false,false,true,false,true,false,true,true,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 24751351 6 5850 23963991 [false,true,false,true,true,false,true,true,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_28943443 : Nat.Prime 28943443 := by
  apply primeViaList 28943443 2 [2,3,3,11,11,97,137]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_11
    · exact prime_11
    · exact prime_97
    · exact prime_137
  · exact power_eval 28943443 2 28943442 1 [false,true,false,false,true,false,true,false,false,false,true,false,false,true,false,true,true,false,false,true,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 28943443 2 14471721 28943442 [true,false,false,true,false,true,false,false,false,true,false,false,true,false,true,true,false,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 9647814 7912360 [false,true,true,false,false,false,true,true,false,true,true,false,true,true,false,false,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 9647814 7912360 [false,true,true,false,false,false,true,true,false,true,true,false,true,true,false,false,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 2631222 9204251 [false,true,true,false,true,true,false,false,false,true,true,false,false,true,false,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 2631222 9204251 [false,true,true,false,true,true,false,false,false,true,true,false,false,true,false,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 298386 10174165 [false,true,false,false,true,false,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 28943443 2 211266 17885460 [false,true,false,false,false,false,true,false,true,false,false,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_34214399 : Nat.Prime 34214399 := by
  apply primeViaList 34214399 7 [2,17107199]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact prime_2
    · exact prime_17107199
  · exact power_eval 34214399 7 34214398 1 [false,true,true,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl
    · exact power_ne_one 34214399 7 17107199 34214398 [true,true,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 34214399 7 2 49 [false,true] (by decide) (by decide) (by decide)
theorem prime_81677689 : Nat.Prime 81677689 := by
  apply primeViaList 81677689 13 [2,2,2,3,29,117353]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_29
    · exact prime_117353
  · exact power_eval 81677689 13 81677688 1 [false,false,false,true,true,true,true,false,true,false,true,true,false,false,true,false,false,true,true,true,true,false,true,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 81677689 13 40838844 81677688 [false,false,true,true,true,true,false,true,false,true,true,false,false,true,false,false,true,true,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 81677689 13 40838844 81677688 [false,false,true,true,true,true,false,true,false,true,true,false,false,true,false,false,true,true,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 81677689 13 40838844 81677688 [false,false,true,true,true,true,false,true,false,true,true,false,false,true,false,false,true,true,true,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 81677689 13 27225896 58017685 [false,false,false,true,false,true,false,false,true,true,true,true,false,true,true,false,true,true,true,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 81677689 13 2816472 74058098 [false,false,false,true,true,false,true,true,true,false,false,true,true,true,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 81677689 13 696 12115368 [false,false,false,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_93211889 : Nat.Prime 93211889 := by
  apply primeViaList 93211889 6 [2,2,2,2,7,11,75659]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_7
    · exact prime_11
    · exact prime_75659
  · exact power_eval 93211889 6 93211888 1 [false,false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,true,true,true,false,false,false,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 93211889 6 46605944 93211888 [false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,true,true,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 46605944 93211888 [false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,true,true,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 46605944 93211888 [false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,true,true,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 46605944 93211888 [false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,true,true,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 13315984 52501649 [false,false,false,false,true,false,false,true,true,true,true,true,false,true,false,false,true,true,false,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 8473808 75285483 [false,false,false,false,true,false,true,true,false,false,true,true,false,false,true,false,true,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 93211889 6 1232 84781106 [false,false,false,false,true,false,true,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_209639161 : Nat.Prime 209639161 := by
  apply primeViaList 209639161 11 [2,2,2,3,3,5,19,30649]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_5
    · exact prime_19
    · exact prime_30649
  · exact power_eval 209639161 11 209639160 1 [false,false,false,true,true,true,true,true,false,true,true,false,true,false,true,true,false,true,true,true,true,true,true,false,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 209639161 11 104819580 209639160 [false,false,true,true,true,true,true,false,true,true,false,true,false,true,true,false,true,true,true,true,true,true,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 104819580 209639160 [false,false,true,true,true,true,true,false,true,true,false,true,false,true,true,false,true,true,true,true,true,true,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 104819580 209639160 [false,false,true,true,true,true,true,false,true,true,false,true,false,true,true,false,true,true,true,true,true,true,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 69879720 145751815 [false,false,false,true,false,true,false,true,true,true,true,false,false,false,true,false,false,true,false,true,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 69879720 145751815 [false,false,false,true,false,true,false,true,true,true,true,false,false,false,true,false,false,true,false,true,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 41927832 85384794 [false,false,false,true,true,false,false,true,false,false,true,false,false,false,true,true,true,true,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 11033640 7247261 [false,false,false,true,false,true,false,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 209639161 11 6840 32385599 [false,false,false,true,true,true,false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_479001587 : Nat.Prime 479001587 := by
  apply primeViaList 479001587 2 [2,7,34214399]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_7
    · exact prime_34214399
  · exact power_eval 479001587 2 479001586 1 [false,true,false,false,true,true,true,true,true,true,false,true,true,true,true,true,false,false,true,true,false,false,false,true,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 479001587 2 239500793 479001586 [true,false,false,true,true,true,true,true,true,false,true,true,true,true,true,false,false,true,true,false,false,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 479001587 2 68428798 131088410 [false,true,true,true,true,true,true,true,true,true,false,false,false,true,false,false,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 479001587 2 14 16384 [false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_479001599 : Nat.Prime 479001599 := by
  apply primeViaList 479001599 13 [2,53,4518883]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_53
    · exact prime_4518883
  · exact power_eval 479001599 13 479001598 1 [false,true,true,true,true,true,true,true,true,true,false,true,true,true,true,true,false,false,true,true,false,false,false,true,false,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 479001599 13 239500799 479001598 [true,true,true,true,true,true,true,true,true,false,true,true,true,true,true,false,false,true,true,false,false,false,true,false,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 479001599 13 9037766 136395750 [false,true,true,false,false,false,true,true,true,true,true,false,false,true,true,true,true,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 479001599 13 106 455485646 [false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_2772151313 : Nat.Prime 2772151313 := by
  apply primeViaList 2772151313 3 [2,2,2,2,7,24751351]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_7
    · exact prime_24751351
  · exact power_eval 2772151313 3 2772151312 1 [false,false,false,false,true,false,false,false,false,false,true,true,false,true,false,true,true,true,false,true,true,true,false,false,true,false,true,false,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2772151313 3 1386075656 2772151312 [false,false,false,true,false,false,false,false,false,true,true,false,true,false,true,true,true,false,true,true,true,false,false,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2772151313 3 1386075656 2772151312 [false,false,false,true,false,false,false,false,false,true,true,false,true,false,true,true,true,false,true,true,true,false,false,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2772151313 3 1386075656 2772151312 [false,false,false,true,false,false,false,false,false,true,true,false,true,false,true,true,true,false,true,true,true,false,false,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2772151313 3 1386075656 2772151312 [false,false,false,true,false,false,false,false,false,true,true,false,true,false,true,true,true,false,true,true,true,false,false,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2772151313 3 396021616 914480840 [false,false,false,false,true,true,true,false,true,true,true,true,false,false,true,true,false,true,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2772151313 3 112 1151348174 [false,false,false,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_3665940643 : Nat.Prime 3665940643 := by
  apply primeViaList 3665940643 2 [2,3,3,7,13,101,22159]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_7
    · exact prime_13
    · exact prime_101
    · exact prime_22159
  · exact power_eval 3665940643 2 3665940642 1 [false,true,false,false,false,true,false,true,false,false,false,false,true,false,true,true,true,false,false,false,false,false,false,true,false,true,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 3665940643 2 1832970321 3665940642 [true,false,false,false,true,false,true,false,false,false,false,true,false,true,true,true,false,false,false,false,false,false,true,false,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 1221980214 1346194079 [false,true,true,false,true,true,false,false,false,false,false,false,true,true,true,true,true,false,true,false,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 1221980214 1346194079 [false,true,true,false,true,true,false,false,false,false,false,false,true,true,true,true,true,false,true,false,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 523705806 459399521 [false,true,true,true,false,false,true,true,true,false,true,true,true,false,false,false,true,true,true,false,true,true,false,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 281995434 2122157936 [false,true,false,true,false,true,false,true,false,false,false,true,false,true,true,true,false,true,true,true,false,false,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 36296442 810977713 [false,true,false,true,true,true,true,true,false,true,true,false,true,false,true,true,true,false,false,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3665940643 2 165438 1584898793 [false,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_4228332349 : Nat.Prime 4228332349 := by
  apply primeViaList 4228332349 2 [2,2,3,1019,345791]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_1019
    · exact prime_345791
  · exact power_eval 4228332349 2 4228332348 1 [false,false,true,true,true,true,false,false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,false,false,false,true,true,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4228332349 2 2114166174 4228332348 [false,true,true,true,true,false,false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,false,false,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4228332349 2 2114166174 4228332348 [false,true,true,true,true,false,false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,false,false,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4228332349 2 1409444116 4078876957 [false,false,true,false,true,false,false,false,true,false,false,true,false,true,true,false,false,true,false,false,false,false,false,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4228332349 2 4149492 1468223621 [false,false,true,false,true,true,true,true,false,false,false,false,true,false,true,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4228332349 2 12228 2506799213 [false,false,true,false,false,false,true,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_4527575069 : Nat.Prime 4527575069 := by
  apply primeViaList 4527575069 2 [2,2,113,2593,3863]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_113
    · exact prime_2593
    · exact prime_3863
  · exact power_eval 4527575069 2 4527575068 1 [false,false,true,true,true,false,false,false,false,false,false,false,true,false,true,false,true,false,true,true,true,false,true,true,true,false,true,true,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4527575069 2 2263787534 4527575068 [false,true,true,true,false,false,false,false,false,false,false,true,false,true,false,true,false,true,true,true,false,true,true,true,false,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4527575069 2 2263787534 4527575068 [false,true,true,true,false,false,false,false,false,false,false,true,false,true,false,true,false,true,true,true,false,true,true,true,false,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4527575069 2 40067036 1845792611 [false,false,true,true,true,false,true,true,true,true,true,true,true,false,true,false,true,true,false,false,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4527575069 2 1746076 3534978979 [false,false,true,true,true,false,false,true,false,false,true,false,false,true,false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4527575069 2 1172036 2744500181 [false,false,true,false,false,false,true,false,false,true,false,false,false,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_5669864243 : Nat.Prime 5669864243 := by
  apply primeViaList 5669864243 2 [2,7,17,23822959]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_7
    · exact prime_17
    · exact prime_23822959
  · exact power_eval 5669864243 2 5669864242 1 [false,true,false,false,true,true,false,false,true,true,false,false,false,false,true,false,true,true,false,false,true,true,true,true,true,false,false,false,true,false,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 5669864243 2 2834932121 5669864242 [true,false,false,true,true,false,false,true,true,false,false,false,false,true,false,true,true,false,false,true,true,true,true,true,false,false,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5669864243 2 809980606 1075465732 [false,true,true,true,true,true,false,true,false,true,false,false,true,false,true,false,true,true,true,false,false,false,true,false,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5669864243 2 333521426 1037445575 [false,true,false,false,true,false,false,false,false,true,false,false,false,true,false,false,true,false,false,false,false,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 5669864243 2 238 222367945 [false,true,true,true,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_52571505397 : Nat.Prime 52571505397 := by
  apply primeViaList 52571505397 2 [2,2,3,47,93211889]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_47
    · exact prime_93211889
  · exact power_eval 52571505397 2 52571505396 1 [false,false,true,false,true,true,true,true,false,true,false,false,false,false,false,true,true,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 52571505397 2 26285752698 52571505396 [false,true,false,true,true,true,true,false,true,false,false,false,false,false,true,true,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 52571505397 2 26285752698 52571505396 [false,true,false,true,true,true,true,false,true,false,false,false,false,false,true,true,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 52571505397 2 17523835132 36346243539 [false,false,true,true,true,true,true,true,false,false,false,false,false,false,false,true,false,false,false,false,false,false,false,true,false,false,true,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 52571505397 2 1118542668 5976003068 [false,false,true,true,false,false,true,false,true,true,false,true,true,false,false,true,true,true,false,true,false,true,false,true,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 52571505397 2 564 31455392009 [false,false,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_315429032383 : Nat.Prime 315429032383 := by
  apply primeViaList 315429032383 3 [2,3,52571505397]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_52571505397
  · exact power_eval 315429032383 3 315429032382 1 [false,true,true,true,true,true,false,true,true,false,false,false,true,false,false,false,true,false,false,true,false,false,false,false,true,false,false,false,true,true,true,false,true,false,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 315429032383 3 157714516191 315429032382 [true,true,true,true,true,false,true,true,false,false,false,true,false,false,false,true,false,false,true,false,false,false,false,true,false,false,false,true,true,true,false,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 315429032383 3 105143010794 67176973686 [false,true,false,true,false,true,true,true,true,false,true,false,false,false,false,false,true,true,false,false,false,false,false,false,true,true,false,true,true,true,true,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 315429032383 3 6 729 [false,true,true] (by decide) (by decide) (by decide)
theorem prime_498567927449 : Nat.Prime 498567927449 := by
  apply primeViaList 498567927449 3 [2,2,2,17,3665940643]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_17
    · exact prime_3665940643
  · exact power_eval 498567927449 3 498567927448 1 [false,false,false,true,true,false,false,true,false,true,true,false,true,false,true,true,false,true,true,false,true,true,true,true,false,false,true,false,true,false,false,false,false,false,true,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 498567927449 3 249283963724 498567927448 [false,false,true,true,false,false,true,false,true,true,false,true,false,true,true,false,true,true,false,true,true,true,true,false,false,true,false,true,false,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 498567927449 3 249283963724 498567927448 [false,false,true,true,false,false,true,false,true,true,false,true,false,true,true,false,true,true,false,true,true,true,true,false,false,true,false,true,false,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 498567927449 3 249283963724 498567927448 [false,false,true,true,false,false,true,false,true,true,false,true,false,true,true,false,true,true,false,true,true,true,true,false,false,true,false,true,false,false,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 498567927449 3 29327525144 418966905937 [false,false,false,true,true,false,false,false,true,false,true,false,false,false,false,true,false,true,true,true,false,false,false,false,false,false,true,false,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 498567927449 3 136 160214299922 [false,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_625793187629 : Nat.Prime 625793187629 := by
  apply primeViaList 625793187629 2 [2,2,7,95143,234907]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_7
    · exact prime_95143
    · exact prime_234907
  · exact power_eval 625793187629 2 625793187628 1 [false,false,true,true,false,true,false,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 625793187629 2 312896593814 625793187628 [false,true,true,false,true,false,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187629 2 312896593814 625793187628 [false,true,true,false,true,false,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187629 2 89399026804 412831307966 [false,false,true,false,true,true,true,false,false,false,true,false,false,true,true,true,false,false,false,true,true,false,false,true,false,false,false,false,true,false,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187629 2 6577396 158726177690 [false,false,true,false,true,true,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187629 2 2664004 546440072573 [false,false,true,false,false,false,true,false,false,true,true,false,false,true,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_625793187653 : Nat.Prime 625793187653 := by
  apply primeViaList 625793187653 2 [2,2,37,4228332349]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_37
    · exact prime_4228332349
  · exact power_eval 625793187653 2 625793187652 1 [false,false,true,false,false,false,true,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 625793187653 2 312896593826 625793187652 [false,true,false,false,false,true,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187653 2 312896593826 625793187652 [false,true,false,false,false,true,false,true,true,true,true,true,true,false,false,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,true,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187653 2 16913329396 172586677064 [false,false,true,false,true,true,true,true,false,false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,false,false,false,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 625793187653 2 148 177749786359 [false,false,true,false,true,false,false,true] (by decide) (by decide) (by decide)
theorem prime_951628008853 : Nat.Prime 951628008853 := by
  apply primeViaList 951628008853 2 [2,2,3,3,113,139,1682951]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_113
    · exact prime_139
    · exact prime_1682951
  · exact power_eval 951628008853 2 951628008852 1 [false,false,true,false,true,false,false,true,true,false,true,true,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 951628008853 2 475814004426 951628008852 [false,true,false,true,false,false,true,true,false,true,true,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 475814004426 951628008852 [false,true,false,true,false,false,true,true,false,true,true,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 317209336284 452513301596 [false,false,true,true,true,false,true,true,true,false,false,true,true,false,true,false,false,true,true,false,false,true,false,false,true,true,false,true,true,false,true,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 317209336284 452513301596 [false,false,true,true,true,false,true,true,true,false,false,true,true,false,true,false,false,true,true,false,false,true,false,false,true,true,false,true,true,false,true,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 8421486804 359632893375 [false,false,true,false,true,false,true,true,false,false,false,false,true,true,false,true,true,false,true,false,true,true,true,true,true,false,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 6846244668 775954188680 [false,false,true,true,true,true,false,false,true,true,true,false,false,true,true,false,true,false,false,false,true,false,false,false,false,false,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008853 2 565452 258989331144 [false,false,true,true,false,false,true,true,false,false,false,false,false,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_951628008911 : Nat.Prime 951628008911 := by
  apply primeViaList 951628008911 13 [2,5,97,197,4979999]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_97
    · exact prime_197
    · exact prime_4979999
  · exact power_eval 951628008911 13 951628008910 1 [false,true,true,true,false,false,true,true,true,false,true,true,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 951628008911 13 475814004455 951628008910 [true,true,true,false,false,true,true,true,false,true,true,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,false,true,false,false,true,true,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008911 13 190325601782 762576825682 [false,true,true,false,true,true,true,true,true,false,true,false,true,true,false,false,false,true,false,true,false,false,true,false,false,false,false,false,true,false,true,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008911 13 9810598030 14804657847 [false,true,true,true,false,false,false,true,false,false,false,true,true,false,true,true,true,false,false,false,false,false,true,true,false,false,false,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008911 13 4830599030 781241596428 [false,true,true,false,true,true,true,false,true,true,true,false,true,false,false,false,true,false,true,true,false,true,true,true,true,true,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 951628008911 13 191090 951445051981 [false,true,false,false,true,true,true,false,false,true,false,true,false,true,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_1638982174891 : Nat.Prime 1638982174891 := by
  apply primeViaList 1638982174891 2 [2,3,5,17,2609,1231771]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_17
    · exact prime_2609
    · exact prime_1231771
  · exact power_eval 1638982174891 2 1638982174890 1 [false,true,false,true,false,true,false,true,false,false,false,true,false,false,true,false,true,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,true,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 1638982174891 2 819491087445 1638982174890 [true,false,true,false,true,false,true,false,false,false,true,false,false,true,false,true,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174891 2 546327391630 289621276758 [false,true,true,true,false,false,false,true,true,false,true,true,false,true,true,false,false,true,true,false,false,true,false,true,true,true,false,false,true,true,false,false,true,true,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174891 2 327796434978 707670950179 [false,true,false,false,false,true,false,false,false,false,false,true,false,true,false,true,false,false,false,false,true,true,false,false,false,true,false,false,true,false,true,false,false,false,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174891 2 96410716170 1528520885442 [false,true,false,true,false,false,false,false,false,false,false,true,false,false,true,true,false,true,true,false,false,false,false,true,false,true,false,false,true,true,true,false,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174891 2 628203210 806713556548 [false,true,false,true,false,false,true,true,false,true,true,true,true,false,false,true,true,false,false,false,true,true,true,false,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174891 2 1330590 723379681740 [false,true,true,true,true,false,false,true,true,false,true,true,false,false,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_1638982174979 : Nat.Prime 1638982174979 := by
  apply primeViaList 1638982174979 2 [2,181,4527575069]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact prime_2
    · exact prime_181
    · exact prime_4527575069
  · exact power_eval 1638982174979 2 1638982174978 1 [false,true,false,false,false,false,false,false,true,false,false,true,false,false,true,false,true,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,true,true,true,true,true,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl
    · exact power_ne_one 1638982174979 2 819491087489 1638982174978 [true,false,false,false,false,false,false,true,false,false,true,false,false,true,false,true,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174979 2 9055150138 665352143141 [false,true,false,true,true,true,false,false,false,false,false,false,false,true,false,true,false,true,false,true,true,true,false,true,true,true,false,true,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 1638982174979 2 362 1478768118618 [false,true,false,true,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_3359677194187 : Nat.Prime 3359677194187 := by
  apply primeViaList 3359677194187 3 [2,3,2671,209639161]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_2671
    · exact prime_209639161
  · exact power_eval 3359677194187 3 3359677194186 1 [false,true,false,true,false,false,true,true,true,true,true,true,true,false,false,true,true,false,true,true,true,false,true,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 3359677194187 3 1679838597093 3359677194186 [true,false,true,false,false,true,true,true,true,true,true,true,false,false,true,true,false,true,true,true,false,true,false,false,false,true,true,true,true,false,false,false,true,true,true,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3359677194187 3 1119892398062 1118708286963 [false,true,true,true,false,true,true,true,true,true,true,true,true,false,true,true,true,false,false,true,false,false,true,true,false,true,true,true,true,true,false,true,false,false,true,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3359677194187 3 1257834966 1814958833233 [false,true,true,false,true,false,true,true,true,false,false,true,false,false,false,false,true,false,false,true,true,true,true,true,false,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 3359677194187 3 16026 3272017035034 [false,true,false,true,true,false,false,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
theorem prime_4224758600939 : Nat.Prime 4224758600939 := by
  apply primeViaList 4224758600939 2 [2,59,1237,28943443]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_59
    · exact prime_1237
    · exact prime_28943443
  · exact power_eval 4224758600939 2 4224758600938 1 [false,true,false,true,false,true,true,true,false,false,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,true,true,false,false,true,false,true,true,true,true,false,true,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl
    · exact power_ne_one 4224758600939 2 2112379300469 4224758600938 [true,false,true,false,true,true,true,false,false,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,true,true,false,false,true,false,true,true,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758600939 2 71606077982 1681057867807 [false,true,true,true,true,false,false,false,false,true,false,true,false,false,false,false,false,true,true,true,false,false,false,false,false,false,true,true,false,true,false,true,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758600939 2 3415326274 3240423490992 [false,true,false,false,false,false,true,false,false,true,true,true,true,true,false,true,true,false,false,false,true,false,false,true,true,true,false,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758600939 2 145966 20660849020 [false,true,true,true,false,true,false,false,false,true,false,true,true,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_4224758601013 : Nat.Prime 4224758601013 := by
  apply primeViaList 4224758601013 2 [2,2,3,127,2772151313]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_127
    · exact prime_2772151313
  · exact power_eval 4224758601013 2 4224758601012 1 [false,false,true,false,true,true,false,false,true,false,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,true,true,false,false,true,false,true,true,true,true,false,true,false,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4224758601013 2 2112379300506 4224758601012 [false,true,false,true,true,false,false,true,false,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,true,true,false,false,true,false,true,true,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758601013 2 2112379300506 4224758601012 [false,true,false,true,true,false,false,true,false,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,true,true,false,false,true,false,true,true,true,true,false,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758601013 2 1408252867004 163272506249 [false,false,true,true,true,true,false,true,true,false,false,false,true,true,true,false,true,false,false,true,false,true,true,false,false,true,false,false,false,true,true,true,true,true,true,false,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758601013 2 33265815756 948011185994 [false,false,true,true,false,false,true,true,false,false,false,false,true,false,false,false,false,false,true,true,false,false,true,true,false,true,true,true,true,true,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4224758601013 2 1524 2067961227630 [false,false,true,false,true,true,true,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_14963020638599389 : Nat.Prime 14963020638599389 := by
  apply primeViaList 14963020638599389 2 [2,2,3,41,61,498567927449]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_41
    · exact prime_61
    · exact prime_498567927449
  · exact power_eval 14963020638599389 2 14963020638599388 1 [false,false,true,true,true,false,true,true,false,false,false,true,true,true,false,false,false,true,true,true,false,true,true,true,true,false,false,true,true,true,false,true,true,false,false,true,false,false,true,true,false,false,false,true,false,true,false,false,true,false,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 14963020638599389 2 7481510319299694 14963020638599388 [false,true,true,true,false,true,true,false,false,false,true,true,true,false,false,false,true,true,true,false,true,true,true,true,false,false,true,true,true,false,true,true,false,false,true,false,false,true,true,false,false,false,true,false,true,false,false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14963020638599389 2 7481510319299694 14963020638599388 [false,true,true,true,false,true,true,false,false,false,true,true,true,false,false,false,true,true,true,false,true,true,true,true,false,false,true,true,true,false,true,true,false,false,true,false,false,true,true,false,false,false,true,false,true,false,false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14963020638599389 2 4987673546199796 7582657021090491 [false,false,true,false,true,true,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,true,true,true,true,false,true,true,true,true,false,false,true,true,false,false,false,false,true,false,false,false,false,true,true,true,false,true,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14963020638599389 2 364951722892668 2589566765441300 [false,false,true,true,true,true,true,false,true,false,true,true,true,false,false,true,true,false,true,true,false,false,true,true,true,false,false,false,true,true,true,true,true,true,false,true,false,true,true,true,true,true,false,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14963020638599389 2 245295420304908 2673257430841397 [false,false,true,true,false,false,false,false,false,true,true,true,false,true,true,false,false,false,true,false,false,true,true,false,false,true,false,true,false,false,true,false,false,false,false,true,true,false,false,false,true,true,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 14963020638599389 2 30012 11022646259793666 [false,false,true,true,true,true,false,false,true,false,true,false,true,true,true] (by decide) (by decide) (by decide)
theorem prime_523938093432307361 : Nat.Prime 523938093432307361 := by
  apply primeViaList 523938093432307361 3 [2,2,2,2,2,5,577547,5669864243]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_2
    · exact prime_5
    · exact prime_577547
    · exact prime_5669864243
  · exact power_eval 523938093432307361 3 523938093432307360 1 [false,false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 523938093432307361 3 261969046716153680 523938093432307360 [false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 261969046716153680 523938093432307360 [false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 261969046716153680 523938093432307360 [false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 261969046716153680 523938093432307360 [false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 261969046716153680 523938093432307360 [false,false,false,false,true,false,true,false,true,true,true,true,true,true,true,true,true,false,false,true,false,true,false,true,true,true,false,false,false,false,true,true,true,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 104787618686461472 470177727658446195 [false,false,false,false,false,true,false,false,false,true,true,false,false,true,true,false,false,true,false,true,false,true,false,true,false,false,true,false,true,true,false,true,false,false,false,true,false,false,true,true,true,true,true,false,false,false,true,false,false,false,true,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 907178278880 447290288364901576 [false,false,false,false,false,true,true,true,true,true,true,true,true,true,true,true,true,false,false,true,false,false,false,false,false,false,false,true,true,true,false,false,true,true,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 523938093432307361 3 92407520 303050967877717987 [false,false,false,false,false,true,true,true,false,true,true,false,false,false,false,false,false,true,false,false,false,false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_37071570787193014351 : Nat.Prime 37071570787193014351 := by
  apply primeViaList 37071570787193014351 3 [2,3,5,5,17,103,7573,49391,377353]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_5
    · exact prime_5
    · exact prime_17
    · exact prime_103
    · exact prime_7573
    · exact prime_49391
    · exact prime_377353
  · exact power_eval 37071570787193014351 3 37071570787193014350 1 [false,true,true,true,false,false,true,false,false,false,false,true,false,false,true,false,true,true,false,false,false,true,true,false,false,false,true,false,false,true,false,true,true,true,true,false,true,true,false,false,true,false,true,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,false,false,false,false,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 37071570787193014351 3 18535785393596507175 37071570787193014350 [true,true,true,false,false,true,false,false,false,false,true,false,false,true,false,true,true,false,false,false,true,true,false,false,false,true,false,false,true,false,true,true,true,true,false,true,true,false,false,true,false,true,true,false,true,false,true,false,false,false,true,true,true,true,false,false,true,false,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 12357190262397671450 2262230447365874470 [false,true,false,true,true,false,false,false,false,false,false,true,true,false,false,false,true,false,false,false,false,true,false,false,false,false,true,true,false,false,false,true,false,true,false,false,true,false,false,false,true,true,true,true,false,false,false,true,true,false,true,true,true,true,true,false,true,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 7414314157438602870 22145866827446503097 [false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,true,true,true,false,false,false,true,false,true,true,true,false,false,false,false,true,true,false,false,false,true,true,true,false,true,true,true,true,false,true,true,true,false,false,true,false,false,true,true,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 7414314157438602870 22145866827446503097 [false,true,true,false,true,true,true,false,false,true,true,true,false,false,false,false,true,true,true,false,false,false,true,false,true,true,true,false,false,false,false,true,true,false,false,false,true,true,true,false,true,true,true,true,false,true,true,true,false,false,true,false,false,true,true,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 2180680634540765550 8112528294151652794 [false,true,true,true,false,true,true,false,true,false,false,false,true,true,false,false,false,false,false,false,false,true,true,false,false,true,true,true,true,true,false,true,true,true,false,true,true,true,true,false,true,false,true,false,true,false,true,false,true,true,false,false,false,false,true,false,false,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 359918162982456450 7045304916926562732 [false,true,false,false,false,false,false,true,false,false,true,true,false,false,true,true,true,true,true,false,false,false,true,true,false,false,true,true,false,false,false,true,true,false,false,true,false,true,false,true,true,true,true,true,false,true,false,true,false,true,true,true,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 4895229207340950 32910231236623020736 [false,true,true,false,true,false,false,true,true,true,true,false,false,true,true,false,true,true,true,true,true,true,true,true,true,false,true,true,true,false,true,false,true,true,true,true,false,true,false,false,false,false,true,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 750573399752850 21079134332628745151 [false,true,false,false,true,false,false,true,false,false,false,false,false,false,true,true,false,true,true,true,true,false,true,true,false,false,true,true,true,true,true,false,false,false,true,false,false,true,false,true,false,true,false,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 37071570787193014351 3 98241091993950 36596305692343668041 [false,true,true,true,true,false,true,false,true,false,false,false,false,false,false,false,false,false,true,false,false,true,true,false,true,false,false,true,false,false,false,true,true,false,false,true,true,false,true,false,true,false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_62910002619840597311 : Nat.Prime 62910002619840597311 := by
  apply primeViaList 62910002619840597311 19 [2,5,36721,2097499,81677689]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_5
    · exact prime_36721
    · exact prime_2097499
    · exact prime_81677689
  · exact power_eval 62910002619840597311 19 62910002619840597310 1 [false,true,true,true,true,true,false,false,true,false,true,true,false,false,false,false,false,true,true,true,true,true,true,false,false,true,true,true,true,true,false,false,false,true,false,false,true,false,false,false,false,true,false,true,true,true,false,false,true,false,true,true,false,false,false,false,true,false,false,true,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 62910002619840597311 19 31455001309920298655 62910002619840597310 [true,true,true,true,true,false,false,true,false,true,true,false,false,false,false,false,true,true,true,true,true,true,false,false,true,true,true,true,true,false,false,false,true,false,false,true,false,false,false,false,true,false,true,true,true,false,false,true,false,true,true,false,false,false,false,true,false,false,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 62910002619840597311 19 12582000523968119462 21267171165696841275 [false,true,true,false,false,true,false,true,false,true,false,false,false,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,true,true,true,false,false,false,false,false,true,false,true,true,false,true,true,true,true,true,false,false,false,false,true,true,true,false,false,true,false,true,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 62910002619840597311 19 1713188709998110 41339553224385100852 [false,true,true,true,true,false,false,false,false,true,true,true,true,false,false,false,false,true,true,true,true,true,true,false,false,false,true,false,true,false,true,true,false,true,false,false,false,true,false,false,false,true,true,false,true,false,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 62910002619840597311 19 29992864177690 23949674969983085250 [false,true,false,true,true,false,false,false,false,true,true,true,true,false,true,true,true,true,false,false,false,false,false,false,false,true,false,false,false,false,true,false,true,true,true,false,false,false,true,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 62910002619840597311 19 770222607790 32017884756347514314 [false,true,true,true,false,true,false,true,true,false,true,true,false,false,true,false,false,false,false,true,true,false,true,true,false,false,true,false,true,false,true,false,true,true,false,false,true,true,false,true] (by decide) (by decide) (by decide)
theorem prime_2319997877718256994509 : Nat.Prime 2319997877718256994509 := by
  apply primeViaList 2319997877718256994509 2 [2,2,3,3,3,41,523938093432307361]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_41
    · exact prime_523938093432307361
  · exact power_eval 2319997877718256994509 2 2319997877718256994508 1 [false,false,true,true,false,false,true,true,false,false,false,true,false,false,true,false,false,false,false,true,true,false,true,true,false,false,false,false,false,false,true,true,false,false,false,true,false,true,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,true,true,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 2319997877718256994509 2 1159998938859128497254 2319997877718256994508 [false,true,true,false,false,true,true,false,false,false,true,false,false,true,false,false,false,false,true,true,false,true,true,false,false,false,false,false,false,true,true,false,false,false,true,false,true,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 1159998938859128497254 2319997877718256994508 [false,true,true,false,false,true,true,false,false,false,true,false,false,true,false,false,false,false,true,true,false,true,true,false,false,false,false,false,false,true,true,false,false,false,true,false,true,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,true,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 773332625906085664836 1434108925706356037451 [false,false,true,false,false,false,true,false,false,false,false,true,true,false,false,false,false,false,false,true,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,true,true,true,true,true,true,false,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,false,true,true,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 773332625906085664836 1434108925706356037451 [false,false,true,false,false,false,true,false,false,false,false,true,true,false,false,false,false,false,false,true,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,true,true,true,true,true,true,false,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,false,true,true,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 773332625906085664836 1434108925706356037451 [false,false,true,false,false,false,true,false,false,false,false,true,true,false,false,false,false,false,false,true,false,false,true,false,false,false,false,false,false,false,true,false,false,false,false,true,true,true,true,true,true,false,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,false,true,true,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 56585314090689194988 601160887801302203407 [false,false,true,true,false,true,true,true,true,true,false,true,false,true,true,false,true,true,true,true,false,true,true,false,true,true,true,false,true,false,false,false,true,false,true,true,true,false,true,false,true,true,false,true,false,true,true,false,true,true,true,false,false,false,true,false,true,false,false,false,true,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 2319997877718256994509 2 4428 1937317367018561603105 [false,false,true,true,false,false,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
theorem prime_15897214934098354465733029663 : Nat.Prime 15897214934098354465733029663 := by
  apply primeViaList 15897214934098354465733029663 3 [2,3,3,3,89,89227,37071570787193014351]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_3
    · exact prime_3
    · exact prime_89
    · exact prime_89227
    · exact prime_37071570787193014351
  · exact power_eval 15897214934098354465733029663 3 15897214934098354465733029662 1 [false,true,true,true,true,false,false,false,true,true,true,true,false,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,false,false,true,false,true,true,false,true,true,true,true,true,false,false,true,false,true,true,false,true,false,false,false,true,false,true,false,true,true,false,false,true,true,false,false,false,true,false,true,true,false,false,false,true,true,true,true,false,true,true,true,false,true,true,true,false,true,false,true,true,false,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 15897214934098354465733029663 3 7948607467049177232866514831 15897214934098354465733029662 [true,true,true,true,false,false,false,true,true,true,true,false,true,false,false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,false,false,true,false,true,true,false,true,true,true,true,true,false,false,true,false,true,true,false,true,false,false,false,true,false,true,false,true,true,false,false,true,true,false,false,false,true,false,true,true,false,false,false,true,true,true,true,false,true,true,true,false,true,true,true,false,true,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 5299071644699451488577676554 5408858747233770905780504980 [false,true,false,true,false,false,false,false,true,false,true,false,false,true,true,false,false,true,false,true,true,true,false,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,true,true,false,true,true,false,false,true,true,true,false,true,false,false,false,true,true,true,true,false,true,true,true,false,true,false,false,false,true,false,false,false,false,true,false,true,false,false,true,false,true,true,true,true,true,false,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 5299071644699451488577676554 5408858747233770905780504980 [false,true,false,true,false,false,false,false,true,false,true,false,false,true,true,false,false,true,false,true,true,true,false,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,true,true,false,true,true,false,false,true,true,true,false,true,false,false,false,true,true,true,true,false,true,true,true,false,true,false,false,false,true,false,false,false,false,true,false,true,false,false,true,false,true,true,true,true,true,false,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 5299071644699451488577676554 5408858747233770905780504980 [false,true,false,true,false,false,false,false,true,false,true,false,false,true,true,false,false,true,false,true,true,true,false,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,true,true,false,true,true,false,false,true,true,true,false,true,false,false,false,true,true,true,true,false,true,true,true,false,true,false,false,false,true,false,false,false,false,true,false,true,false,false,true,false,true,true,true,true,true,false,false,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 178620392517959038940820558 2951215237367840662758688568 [false,true,true,true,false,false,true,false,false,false,true,false,true,true,false,false,true,false,true,false,false,true,true,true,false,true,false,true,true,false,true,true,true,false,false,true,false,false,false,true,false,false,true,false,false,false,true,false,true,true,false,false,false,false,false,true,true,false,false,false,false,true,true,true,false,true,true,false,true,false,true,false,false,false,false,false,false,false,true,true,true,true,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 178165969203249626970906 15409111411747413036483825593 [false,true,false,true,true,false,false,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,true,true,true,true,true,true,false,false,false,false,false,false,true,true,false,false,true,false,true,false,false,false,true,true,true,true,true,false,false,false,false,false,true,true,false,true,false,false,true,true,false,false,true,false,true,true,true,false,true,true,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 15897214934098354465733029663 3 428824962 4557268712347615478566601839 [false,true,false,false,false,false,false,true,true,false,false,true,true,false,true,false,true,true,true,true,false,false,false,true,true,false,false,true,true] (by decide) (by decide) (by decide)
theorem prime_352600227238301502049958597925341 : Nat.Prime 352600227238301502049958597925341 := by
  apply primeViaList 352600227238301502049958597925341 2 [2,2,5,1109,15897214934098354465733029663]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_5
    · exact prime_1109
    · exact prime_15897214934098354465733029663
  · exact power_eval 352600227238301502049958597925341 2 352600227238301502049958597925340 1 [false,false,true,true,true,false,true,true,true,false,false,true,true,false,false,true,false,true,true,true,false,false,false,false,false,true,true,true,false,false,true,false,true,false,true,false,false,false,false,true,false,true,false,true,false,true,true,false,true,false,false,false,false,false,false,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,true,false,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 352600227238301502049958597925341 2 176300113619150751024979298962670 352600227238301502049958597925340 [false,true,true,true,false,true,true,true,false,false,true,true,false,false,true,false,true,true,true,false,false,false,false,false,true,true,true,false,false,true,false,true,false,true,false,false,false,false,true,false,true,false,true,false,true,true,false,true,false,false,false,false,false,false,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,true,false,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925341 2 176300113619150751024979298962670 352600227238301502049958597925340 [false,true,true,true,false,true,true,true,false,false,true,true,false,false,true,false,true,true,true,false,false,false,false,false,true,true,true,false,false,true,false,true,false,true,false,false,false,false,true,false,true,false,true,false,true,true,false,true,false,false,false,false,false,false,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,true,false,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925341 2 70520045447660300409991719585068 178203377765078774315839727182973 [false,false,true,true,false,true,false,false,true,false,true,false,false,false,false,true,false,false,true,true,true,false,false,true,true,true,true,true,false,false,false,false,true,false,false,false,false,false,false,true,false,false,false,true,false,false,true,false,false,false,false,false,false,false,false,true,true,false,true,true,true,true,true,false,false,true,false,false,false,false,false,false,false,false,true,false,false,true,true,false,false,true,true,true,false,false,false,true,false,true,true,false,true,false,false,false,false,true,false,true,true,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925341 2 317944298681967089314660593260 49871304074514478270672940977002 [false,false,true,true,false,true,true,false,false,true,true,true,false,true,false,true,true,true,true,true,false,true,false,true,true,false,false,false,false,false,false,false,false,true,true,false,false,false,false,true,false,true,true,true,false,false,false,true,false,false,false,true,true,true,false,true,false,false,true,false,false,false,false,false,false,false,false,true,true,false,false,false,false,false,true,true,true,false,true,false,true,false,true,false,true,false,true,false,true,true,false,false,false,false,false,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925341 2 22180 147224568298809120881369731878145 [false,false,true,false,false,true,false,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_352600227238301502049958597925403 : Nat.Prime 352600227238301502049958597925403 := by
  apply primeViaList 352600227238301502049958597925403 7 [2,3,7,167,3359677194187,14963020638599389]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_7
    · exact prime_167
    · exact prime_3359677194187
    · exact prime_14963020638599389
  · exact power_eval 352600227238301502049958597925403 7 352600227238301502049958597925402 1 [false,true,false,true,true,false,false,false,false,true,false,true,true,false,false,true,false,true,true,true,false,false,false,false,false,true,true,true,false,false,true,false,true,false,true,false,false,false,false,true,false,true,false,true,false,true,true,false,true,false,false,false,false,false,false,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,true,false,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 352600227238301502049958597925403 7 176300113619150751024979298962701 352600227238301502049958597925402 [true,false,true,true,false,false,false,false,true,false,true,true,false,false,true,false,true,true,true,false,false,false,false,false,true,true,true,false,false,true,false,true,false,true,false,false,false,false,true,false,true,false,true,false,true,true,false,true,false,false,false,false,false,false,true,true,true,false,false,true,true,true,false,false,false,true,true,false,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,false,false,true,true,true,false,false,true,false,false,false,true,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925403 7 117533409079433834016652865975134 287577831960847844023338058372293 [false,true,true,true,true,false,true,false,true,true,false,false,true,true,false,false,false,true,false,true,true,false,true,false,true,true,true,true,false,true,true,false,false,false,true,true,false,true,false,false,false,true,true,true,false,false,true,true,true,false,true,false,true,false,true,true,true,true,false,true,true,true,true,false,true,false,false,true,true,false,true,false,true,false,false,false,true,false,true,false,true,false,true,true,false,true,true,true,false,true,false,true,true,true,true,false,true,true,false,true,false,false,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925403 7 50371461034043071721422656846486 228356214258476639239884924254245 [false,true,true,false,true,false,false,true,false,true,false,true,true,true,false,false,true,true,false,true,false,false,true,false,false,false,true,false,true,false,true,false,true,false,true,false,false,true,false,true,false,true,false,true,false,true,true,true,true,false,true,true,false,true,true,true,true,true,false,true,false,true,true,true,false,true,false,true,false,false,true,false,false,true,true,true,true,true,true,true,true,true,true,false,true,true,true,true,false,true,true,false,false,false,true,true,true,true,false,true,true,true,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925403 7 2111378606217374263772207173206 190680870788887245112174531230151 [false,true,true,false,true,false,true,false,false,true,true,true,false,false,true,true,false,false,false,true,true,true,false,false,true,true,true,true,false,true,false,true,true,false,true,false,true,true,false,true,false,false,true,true,false,true,true,true,true,false,false,false,false,false,true,true,true,true,false,false,false,false,false,false,false,true,true,false,false,true,true,true,false,true,false,false,true,true,true,false,true,true,false,true,true,true,false,false,false,true,true,false,false,true,false,true,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925403 7 104950626759136114446 47032245075049457162207610445174 [false,true,true,true,false,false,false,false,true,true,true,false,true,true,true,true,true,false,false,true,false,true,true,true,false,false,true,false,true,true,false,false,false,false,true,true,true,true,true,true,false,true,true,false,false,false,false,true,true,true,false,true,true,true,true,false,false,false,false,false,true,true,false,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 352600227238301502049958597925403 7 23564775840027618 113658959773703555180359933142087 [false,true,false,false,false,true,true,true,true,true,false,false,true,false,false,false,false,false,false,true,false,true,false,false,true,false,true,true,false,true,true,true,true,false,false,true,false,false,false,false,false,false,false,true,true,true,false,true,true,true,false,false,true,false,true] (by decide) (by decide) (by decide)
theorem prime_4498990032296049864443764715000903501 : Nat.Prime 4498990032296049864443764715000903501 := by
  apply primeViaList 4498990032296049864443764715000903501 3 [2,2,5,5,5,199,8431,2311667,2319997877718256994509]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_2
    · exact prime_5
    · exact prime_5
    · exact prime_5
    · exact prime_199
    · exact prime_8431
    · exact prime_2311667
    · exact prime_2319997877718256994509
  · exact power_eval 4498990032296049864443764715000903501 3 4498990032296049864443764715000903500 1 [false,false,true,true,false,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,false,true,true,false,true,true,false,false,true,false,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,false,false,true,true,true,false,false,true,false,false,false,false,false,true,true,false,true,true,true,false,true,false,false,true,true,false,true,false,true,false,true,false,true,false,false,true,true,true,true,false,false,true,false,false,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4498990032296049864443764715000903501 3 2249495016148024932221882357500451750 4498990032296049864443764715000903500 [false,true,true,false,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,false,true,true,false,true,true,false,false,true,false,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,false,false,true,true,true,false,false,true,false,false,false,false,false,true,true,false,true,true,true,false,true,false,false,true,true,false,true,false,true,false,true,false,true,false,false,true,true,true,true,false,false,true,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 2249495016148024932221882357500451750 4498990032296049864443764715000903500 [false,true,true,false,false,true,false,true,true,true,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,false,true,true,false,true,true,false,false,true,false,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,false,false,true,true,true,false,false,true,false,false,false,false,false,true,true,false,true,true,true,false,true,false,false,true,true,false,true,false,true,false,true,false,true,false,false,true,true,true,true,false,false,true,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 899798006459209972888752943000180700 2199318929234564306502272581822309321 [false,false,true,true,true,false,true,true,true,true,true,false,true,false,true,true,true,true,false,true,false,true,true,true,true,true,true,true,false,true,false,true,false,false,false,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,true,true,false,true,false,true,false,false,false,true,true,false,false,false,true,true,false,false,true,false,false,false,false,true,true,false,true,true,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,true,true,false,true,true,true,false,true,true,false,true,false,false,true,false,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 899798006459209972888752943000180700 2199318929234564306502272581822309321 [false,false,true,true,true,false,true,true,true,true,true,false,true,false,true,true,true,true,false,true,false,true,true,true,true,true,true,true,false,true,false,true,false,false,false,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,true,true,false,true,false,true,false,false,false,true,true,false,false,false,true,true,false,false,true,false,false,false,false,true,true,false,true,true,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,true,true,false,true,true,true,false,true,true,false,true,false,false,true,false,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 899798006459209972888752943000180700 2199318929234564306502272581822309321 [false,false,true,true,true,false,true,true,true,true,true,false,true,false,true,true,true,true,false,true,false,true,true,true,true,true,true,true,false,true,false,true,false,false,false,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,true,true,false,true,false,true,false,false,false,true,true,false,false,false,true,true,false,false,true,false,false,false,false,true,true,false,true,true,true,false,false,true,true,false,true,false,true,false,false,true,false,false,false,false,true,true,true,true,false,true,true,true,false,true,true,false,true,false,false,true,false,true,false,true,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 22607990112040451580119420678396500 1609905039092281264472666655862163901 [false,false,true,false,true,false,true,false,false,true,false,true,true,false,true,false,true,true,false,false,false,false,false,false,true,true,false,true,false,true,false,false,false,true,true,true,true,true,false,true,true,false,false,true,false,false,false,true,true,false,false,true,true,false,false,false,true,false,true,false,false,false,false,false,true,false,true,true,false,true,true,false,false,false,false,true,true,true,true,false,true,false,true,false,false,true,true,true,true,true,false,false,true,true,true,true,false,false,false,true,false,true,false,true,false,true,false,true,true,false,true,false,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 533624722132137334176700832048500 1596333955864110718087417971724882101 [false,false,true,false,true,true,true,false,true,false,true,false,false,true,true,false,false,true,false,false,true,false,true,false,false,true,false,true,false,false,false,true,false,false,false,true,true,true,true,false,true,true,true,true,true,true,true,false,false,false,true,true,false,false,true,true,false,false,false,true,true,false,true,true,true,false,true,false,true,false,true,true,false,true,true,false,false,false,false,true,false,false,false,true,true,true,true,false,false,true,false,true,false,false,true,false,true,true,true,true,false,false,true,false,false,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 1946210259650741159710185210500 2420518293089264796081048955191355025 [false,false,true,false,false,false,false,true,false,true,false,false,false,false,true,true,true,true,false,false,true,true,false,false,true,false,false,false,false,false,true,false,true,false,true,false,true,false,false,false,false,true,true,true,true,true,false,true,false,true,true,false,true,true,true,false,false,false,false,true,true,false,true,false,true,false,true,true,false,false,false,false,true,false,true,false,false,true,true,false,true,true,false,true,false,false,false,true,false,false,false,false,true,false,false,true,false,false,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903501 3 1939221615461500 2542306819365424254294760397643574273 [false,false,true,true,true,true,true,false,false,false,true,false,false,false,true,true,true,true,true,false,false,false,false,true,true,true,true,false,true,true,false,false,false,true,true,false,true,true,false,true,true,true,false,false,false,true,true,true,false,true,true] (by decide) (by decide) (by decide)
theorem prime_4498990032296049864443764715000903587 : Nat.Prime 4498990032296049864443764715000903587 := by
  apply primeViaList 4498990032296049864443764715000903587 2 [2,3,29,1303,315429032383,62910002619840597311]
  · decide
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact prime_2
    · exact prime_3
    · exact prime_29
    · exact prime_1303
    · exact prime_315429032383
    · exact prime_62910002619840597311
  · exact power_eval 4498990032296049864443764715000903587 2 4498990032296049864443764715000903586 1 [false,true,false,false,false,true,false,true,true,true,true,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,false,true,true,false,true,true,false,false,true,false,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,false,false,true,true,true,false,false,true,false,false,false,false,false,true,true,false,true,true,true,false,true,false,false,true,true,false,true,false,true,false,true,false,true,false,false,true,true,true,true,false,false,true,false,false,false,true,true,false,true,true] (by decide) (by decide)
  · intro r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
    · exact power_ne_one 4498990032296049864443764715000903587 2 2249495016148024932221882357500451793 4498990032296049864443764715000903586 [true,false,false,false,true,false,true,true,true,true,false,true,true,false,false,true,true,false,true,true,false,false,true,true,true,true,true,false,true,true,false,true,true,false,false,true,false,true,true,false,true,false,false,true,false,false,false,false,true,false,true,true,false,true,true,false,true,true,false,true,true,true,true,false,true,true,true,true,true,false,true,false,false,true,true,true,false,false,true,false,false,false,false,false,true,true,false,true,true,true,false,true,false,false,true,true,false,true,false,true,false,true,false,true,false,false,true,true,true,true,false,false,true,false,false,false,true,true,false,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903587 2 1499663344098683288147921571666967862 342647772917117649074111358028759177 [false,true,true,false,true,true,false,false,true,false,true,true,true,true,false,true,true,true,false,false,true,true,false,false,true,false,true,false,false,true,false,false,true,false,false,false,true,true,true,true,false,false,false,false,true,true,false,true,false,false,false,true,false,false,true,false,false,true,false,false,true,false,true,false,false,true,false,true,false,true,true,true,false,true,true,true,true,false,true,true,false,true,false,true,false,false,true,true,true,true,true,false,false,false,false,true,false,false,true,true,true,false,false,false,true,true,false,false,true,false,true,true,false,false,false,false,false,true,false,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903587 2 155137587320553443601509128103479434 4126402005759668122755336203194570074 [false,true,false,true,false,false,false,true,false,false,false,true,false,false,true,false,true,true,true,true,false,true,true,false,true,true,true,true,true,true,true,false,true,false,false,true,false,false,true,true,false,false,true,true,false,true,false,false,true,false,false,true,true,false,false,false,false,false,true,false,false,false,false,true,false,false,false,false,true,true,true,false,false,false,false,false,true,false,true,true,true,false,true,true,true,false,false,false,false,false,true,false,false,true,false,true,true,true,true,true,true,false,true,true,false,false,false,false,false,true,true,true,true,false,true,true,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903587 2 3452793578124366741706649819647662 286970164674572134603013959624761557 [false,true,true,true,false,true,false,true,false,true,true,true,false,false,false,true,true,true,false,false,false,false,false,true,false,true,true,true,true,true,true,true,false,false,true,true,true,false,true,true,false,true,false,false,false,false,false,true,false,false,false,false,false,false,true,true,true,false,true,false,true,false,true,true,true,false,false,true,true,false,true,true,false,false,false,true,true,true,true,true,false,true,false,false,false,false,true,true,true,false,false,false,false,true,true,false,false,false,true,true,true,true,false,false,false,true,false,true,false,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903587 2 14263081613975499903544542 1098452418710839402980189686099568154 [false,true,true,true,true,false,true,true,false,false,true,true,false,true,false,false,true,true,true,true,false,false,false,true,true,true,true,true,false,false,true,false,true,false,true,false,true,false,false,true,true,false,false,false,true,false,true,true,true,true,true,true,true,false,false,false,false,false,true,false,true,true,false,false,true,true,false,false,true,false,true,false,false,false,true,true,false,false,true,true,true,true,false,true] (by decide) (by decide) (by decide)
    · exact power_ne_one 4498990032296049864443764715000903587 2 71514701079938526 2268240444570823272163596054058911401 [false,true,true,true,true,false,true,true,true,false,true,false,false,false,false,true,false,true,true,false,true,false,false,false,false,true,false,false,false,true,true,true,true,false,true,true,true,true,false,false,false,true,false,false,true,false,false,false,false,true,true,true,true,true,true,true] (by decide) (by decide) (by decide)
theorem witness_1 : (19:ℕ)-1=18 := by decide
theorem pair_1 : 23*19 ∣ ((19:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 23 19 4 prime_23 prime_19 (by decide) ⟨2,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_1
theorem witness_2 : (19:ℕ)-1=18 := by decide
theorem pair_2 : 29*19 ∣ ((19:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 29 19 10 prime_29 prime_19 (by decide) ⟨5,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_2
theorem witness_3 : (479001587:ℕ)-1=479001586 := by decide
theorem pair_3 : 479001599*479001587 ∣ ((479001587:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 479001599 479001587 12 prime_479001599 prime_479001587 (by decide) ⟨6,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_3
theorem witness_4 : (41:ℕ)-1=40 := by decide
theorem pair_4 : 59*41 ∣ ((41:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 59 41 18 prime_59 prime_41 (by decide) ⟨9,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_4
theorem witness_5 : (625793187629:ℕ)-1=625793187628 := by decide
theorem pair_5 : 625793187653*625793187629 ∣ ((625793187629:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 625793187653 625793187629 24 prime_625793187653 prime_625793187629 (by decide) ⟨12,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_5
theorem witness_6 : (211:ℕ)-1=210 := by decide
theorem pair_6 : 239*211 ∣ ((211:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 239 211 28 prime_239 prime_211 (by decide) ⟨14,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_6
theorem witness_7 : (19:ℕ)-1=18 := by decide
theorem pair_7 : 61*19 ∣ ((19:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 61 19 42 prime_61 prime_19 (by decide) ⟨21,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_7
theorem witness_8 : (17:ℕ)-1=16 := by decide
theorem pair_8 : 61*17 ∣ ((17:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 61 17 44 prime_61 prime_17 (by decide) ⟨22,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_8
theorem witness_9 : (37:ℕ)-1=36 := by decide
theorem pair_9 : 83*37 ∣ ((37:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 83 37 46 prime_83 prime_37 (by decide) ⟨23,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_9
theorem witness_10 : (6043:ℕ)-1=6042 := by decide
theorem pair_10 : 6089*6043 ∣ ((6043:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 6089 6043 46 prime_6089 prime_6043 (by decide) ⟨23,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_10
theorem witness_11 : (19:ℕ)-1=18 := by decide
theorem pair_11 : 67*19 ∣ ((19:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 67 19 48 prime_67 prime_19 (by decide) ⟨24,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_11
theorem witness_12 : (919:ℕ)-1=918 := by decide
theorem pair_12 : 967*919 ∣ ((919:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 967 919 48 prime_967 prime_919 (by decide) ⟨24,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_12
theorem witness_13 : (167329:ℕ)-1=167328 := by decide
theorem pair_13 : 167381*167329 ∣ ((167329:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 167381 167329 52 prime_167381 prime_167329 (by decide) ⟨26,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_13
theorem witness_14 : (547:ℕ)-1=546 := by decide
theorem pair_14 : 601*547 ∣ ((547:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 601 547 54 prime_601 prime_547 (by decide) ⟨27,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_14
theorem witness_15 : (951628008853:ℕ)-1=951628008852 := by decide
theorem pair_15 : 951628008911*951628008853 ∣ ((951628008853:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 951628008911 951628008853 58 prime_951628008911 prime_951628008853 (by decide) ⟨29,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_15
theorem witness_16 : (352600227238301502049958597925341:ℕ)-1=352600227238301502049958597925340 := by decide
theorem pair_16 : 352600227238301502049958597925403*352600227238301502049958597925341 ∣ ((352600227238301502049958597925341:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 352600227238301502049958597925403 352600227238301502049958597925341 62 prime_352600227238301502049958597925403 prime_352600227238301502049958597925341 (by decide) ⟨31,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_16
theorem witness_17 : (367:ℕ)-1=366 := by decide
theorem pair_17 : 431*367 ∣ ((367:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 431 367 64 prime_431 prime_367 (by decide) ⟨32,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_17
theorem witness_18 : (1753:ℕ)-1=1752 := by decide
theorem pair_18 : 1823*1753 ∣ ((1753:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 1823 1753 70 prime_1823 prime_1753 (by decide) ⟨35,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_18
theorem witness_19 : (262747:ℕ)-1=262746 := by decide
theorem pair_19 : 262819*262747 ∣ ((262747:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 262819 262747 72 prime_262819 prime_262747 (by decide) ⟨36,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_19
theorem witness_20 : (4224758600939:ℕ)-1=4224758600938 := by decide
theorem pair_20 : 4224758601013*4224758600939 ∣ ((4224758600939:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 4224758601013 4224758600939 74 prime_4224758601013 prime_4224758600939 (by decide) ⟨37,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_20
theorem witness_21 : (443:ℕ)-1=442 := by decide
theorem pair_21 : 521*443 ∣ ((443:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 521 443 78 prime_521 prime_443 (by decide) ⟨39,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_21
theorem witness_22 : (1270667:ℕ)-1=1270666 := by decide
theorem pair_22 : 1270747*1270667 ∣ ((1270667:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 1270747 1270667 80 prime_1270747 prime_1270667 (by decide) ⟨40,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_22
theorem witness_23 : (577:ℕ)-1=576 := by decide
theorem pair_23 : 661*577 ∣ ((577:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 661 577 84 prime_661 prime_577 (by decide) ⟨42,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_23
theorem witness_24 : (769:ℕ)-1=768 := by decide
theorem pair_24 : 853*769 ∣ ((769:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 853 769 84 prime_853 prime_769 (by decide) ⟨42,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_24
theorem witness_25 : (4498990032296049864443764715000903501:ℕ)-1=4498990032296049864443764715000903500 := by decide
theorem pair_25 : 4498990032296049864443764715000903587*4498990032296049864443764715000903501 ∣ ((4498990032296049864443764715000903501:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 4498990032296049864443764715000903587 4498990032296049864443764715000903501 86 prime_4498990032296049864443764715000903587 prime_4498990032296049864443764715000903501 (by decide) ⟨43,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_25
theorem witness_26 : (1638982174891:ℕ)-1=1638982174890 := by decide
theorem pair_26 : 1638982174979*1638982174891 ∣ ((1638982174891:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 1638982174979 1638982174891 88 prime_1638982174979 prime_1638982174891 (by decide) ⟨44,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_26
theorem witness_27 : (103:ℕ)-1=102 := by decide
theorem pair_27 : 193*103 ∣ ((103:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 193 103 90 prime_193 prime_103 (by decide) ⟨45,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_27
theorem witness_28 : (7:ℕ)-1=6 := by decide
theorem pair_28 : 103*7 ∣ ((7:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 103 7 96 prime_103 prime_7 (by decide) ⟨48,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_28
theorem witness_29 : (787:ℕ)-1=786 := by decide
theorem pair_29 : 883*787 ∣ ((787:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 883 787 96 prime_883 prime_787 (by decide) ⟨48,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_29
theorem witness_30 : (401:ℕ)-1=400 := by decide
theorem pair_30 : 499*401 ∣ ((401:ℕ)-1).factorial+1 := by
  have H := (evenReflectionWilson 499 401 98 prime_499 prime_401 (by decide) ⟨49,by decide⟩ (by decide)).mp (by decide)
  exact H
#print axioms pair_30
end EvenReflection1073

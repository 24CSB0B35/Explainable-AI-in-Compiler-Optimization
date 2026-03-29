; ModuleID = '/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/src/analysis/../../tests/large_ml_optimized_injected.ll'
source_filename = "tests/large.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx15.0.0"

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @big_func(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  store i32 0, ptr %3, align 4
  %4 = load i32, ptr %3, align 4
  %5 = add nsw i32 %4, 0
  store i32 %5, ptr %3, align 4
  %6 = load i32, ptr %3, align 4
  %7 = add nsw i32 %6, 1
  store i32 %7, ptr %3, align 4
  %8 = load i32, ptr %3, align 4
  %9 = add nsw i32 %8, 2
  store i32 %9, ptr %3, align 4
  %10 = load i32, ptr %3, align 4
  %11 = add nsw i32 %10, 3
  store i32 %11, ptr %3, align 4
  %12 = load i32, ptr %3, align 4
  %13 = add nsw i32 %12, 4
  store i32 %13, ptr %3, align 4
  %14 = load i32, ptr %3, align 4
  %15 = add nsw i32 %14, 5
  store i32 %15, ptr %3, align 4
  %16 = load i32, ptr %3, align 4
  %17 = add nsw i32 %16, 6
  store i32 %17, ptr %3, align 4
  %18 = load i32, ptr %3, align 4
  %19 = add nsw i32 %18, 7
  store i32 %19, ptr %3, align 4
  %20 = load i32, ptr %3, align 4
  %21 = add nsw i32 %20, 8
  store i32 %21, ptr %3, align 4
  %22 = load i32, ptr %3, align 4
  %23 = add nsw i32 %22, 9
  store i32 %23, ptr %3, align 4
  %24 = load i32, ptr %3, align 4
  %25 = add nsw i32 %24, 10
  store i32 %25, ptr %3, align 4
  %26 = load i32, ptr %3, align 4
  %27 = add nsw i32 %26, 11
  store i32 %27, ptr %3, align 4
  %28 = load i32, ptr %3, align 4
  %29 = add nsw i32 %28, 12
  store i32 %29, ptr %3, align 4
  %30 = load i32, ptr %3, align 4
  %31 = add nsw i32 %30, 13
  store i32 %31, ptr %3, align 4
  %32 = load i32, ptr %3, align 4
  %33 = add nsw i32 %32, 14
  store i32 %33, ptr %3, align 4
  %34 = load i32, ptr %3, align 4
  %35 = add nsw i32 %34, 15
  store i32 %35, ptr %3, align 4
  %36 = load i32, ptr %3, align 4
  %37 = add nsw i32 %36, 16
  store i32 %37, ptr %3, align 4
  %38 = load i32, ptr %3, align 4
  %39 = add nsw i32 %38, 17
  store i32 %39, ptr %3, align 4
  %40 = load i32, ptr %3, align 4
  %41 = add nsw i32 %40, 18
  store i32 %41, ptr %3, align 4
  %42 = load i32, ptr %3, align 4
  %43 = add nsw i32 %42, 19
  store i32 %43, ptr %3, align 4
  %44 = load i32, ptr %3, align 4
  %45 = add nsw i32 %44, 20
  store i32 %45, ptr %3, align 4
  %46 = load i32, ptr %3, align 4
  %47 = add nsw i32 %46, 21
  store i32 %47, ptr %3, align 4
  %48 = load i32, ptr %3, align 4
  %49 = add nsw i32 %48, 22
  store i32 %49, ptr %3, align 4
  %50 = load i32, ptr %3, align 4
  %51 = add nsw i32 %50, 23
  store i32 %51, ptr %3, align 4
  %52 = load i32, ptr %3, align 4
  %53 = add nsw i32 %52, 24
  store i32 %53, ptr %3, align 4
  %54 = load i32, ptr %3, align 4
  %55 = add nsw i32 %54, 25
  store i32 %55, ptr %3, align 4
  %56 = load i32, ptr %3, align 4
  %57 = add nsw i32 %56, 26
  store i32 %57, ptr %3, align 4
  %58 = load i32, ptr %3, align 4
  %59 = add nsw i32 %58, 27
  store i32 %59, ptr %3, align 4
  %60 = load i32, ptr %3, align 4
  %61 = add nsw i32 %60, 28
  store i32 %61, ptr %3, align 4
  %62 = load i32, ptr %3, align 4
  %63 = add nsw i32 %62, 29
  store i32 %63, ptr %3, align 4
  %64 = load i32, ptr %3, align 4
  %65 = add nsw i32 %64, 30
  store i32 %65, ptr %3, align 4
  %66 = load i32, ptr %3, align 4
  %67 = add nsw i32 %66, 31
  store i32 %67, ptr %3, align 4
  %68 = load i32, ptr %3, align 4
  %69 = add nsw i32 %68, 32
  store i32 %69, ptr %3, align 4
  %70 = load i32, ptr %3, align 4
  %71 = add nsw i32 %70, 33
  store i32 %71, ptr %3, align 4
  %72 = load i32, ptr %3, align 4
  %73 = add nsw i32 %72, 34
  store i32 %73, ptr %3, align 4
  %74 = load i32, ptr %3, align 4
  %75 = add nsw i32 %74, 35
  store i32 %75, ptr %3, align 4
  %76 = load i32, ptr %3, align 4
  %77 = add nsw i32 %76, 36
  store i32 %77, ptr %3, align 4
  %78 = load i32, ptr %3, align 4
  %79 = add nsw i32 %78, 37
  store i32 %79, ptr %3, align 4
  %80 = load i32, ptr %3, align 4
  %81 = add nsw i32 %80, 38
  store i32 %81, ptr %3, align 4
  %82 = load i32, ptr %3, align 4
  %83 = add nsw i32 %82, 39
  store i32 %83, ptr %3, align 4
  %84 = load i32, ptr %3, align 4
  %85 = add nsw i32 %84, 40
  store i32 %85, ptr %3, align 4
  %86 = load i32, ptr %3, align 4
  %87 = add nsw i32 %86, 41
  store i32 %87, ptr %3, align 4
  %88 = load i32, ptr %3, align 4
  %89 = add nsw i32 %88, 42
  store i32 %89, ptr %3, align 4
  %90 = load i32, ptr %3, align 4
  %91 = add nsw i32 %90, 43
  store i32 %91, ptr %3, align 4
  %92 = load i32, ptr %3, align 4
  %93 = add nsw i32 %92, 44
  store i32 %93, ptr %3, align 4
  %94 = load i32, ptr %3, align 4
  %95 = add nsw i32 %94, 45
  store i32 %95, ptr %3, align 4
  %96 = load i32, ptr %3, align 4
  %97 = add nsw i32 %96, 46
  store i32 %97, ptr %3, align 4
  %98 = load i32, ptr %3, align 4
  %99 = add nsw i32 %98, 47
  store i32 %99, ptr %3, align 4
  %100 = load i32, ptr %3, align 4
  %101 = add nsw i32 %100, 48
  store i32 %101, ptr %3, align 4
  %102 = load i32, ptr %3, align 4
  %103 = add nsw i32 %102, 49
  store i32 %103, ptr %3, align 4
  %104 = load i32, ptr %3, align 4
  %105 = add nsw i32 %104, 50
  store i32 %105, ptr %3, align 4
  %106 = load i32, ptr %3, align 4
  %107 = add nsw i32 %106, 51
  store i32 %107, ptr %3, align 4
  %108 = load i32, ptr %3, align 4
  %109 = add nsw i32 %108, 52
  store i32 %109, ptr %3, align 4
  %110 = load i32, ptr %3, align 4
  %111 = add nsw i32 %110, 53
  store i32 %111, ptr %3, align 4
  %112 = load i32, ptr %3, align 4
  %113 = add nsw i32 %112, 54
  store i32 %113, ptr %3, align 4
  %114 = load i32, ptr %3, align 4
  %115 = add nsw i32 %114, 55
  store i32 %115, ptr %3, align 4
  %116 = load i32, ptr %3, align 4
  %117 = add nsw i32 %116, 56
  store i32 %117, ptr %3, align 4
  %118 = load i32, ptr %3, align 4
  %119 = add nsw i32 %118, 57
  store i32 %119, ptr %3, align 4
  %120 = load i32, ptr %3, align 4
  %121 = add nsw i32 %120, 58
  store i32 %121, ptr %3, align 4
  %122 = load i32, ptr %3, align 4
  %123 = add nsw i32 %122, 59
  store i32 %123, ptr %3, align 4
  %124 = load i32, ptr %3, align 4
  %125 = add nsw i32 %124, 60
  store i32 %125, ptr %3, align 4
  %126 = load i32, ptr %3, align 4
  %127 = add nsw i32 %126, 61
  store i32 %127, ptr %3, align 4
  %128 = load i32, ptr %3, align 4
  %129 = add nsw i32 %128, 62
  store i32 %129, ptr %3, align 4
  %130 = load i32, ptr %3, align 4
  %131 = add nsw i32 %130, 63
  store i32 %131, ptr %3, align 4
  %132 = load i32, ptr %3, align 4
  %133 = add nsw i32 %132, 64
  store i32 %133, ptr %3, align 4
  %134 = load i32, ptr %3, align 4
  %135 = add nsw i32 %134, 65
  store i32 %135, ptr %3, align 4
  %136 = load i32, ptr %3, align 4
  %137 = add nsw i32 %136, 66
  store i32 %137, ptr %3, align 4
  %138 = load i32, ptr %3, align 4
  %139 = add nsw i32 %138, 67
  store i32 %139, ptr %3, align 4
  %140 = load i32, ptr %3, align 4
  %141 = add nsw i32 %140, 68
  store i32 %141, ptr %3, align 4
  %142 = load i32, ptr %3, align 4
  %143 = add nsw i32 %142, 69
  store i32 %143, ptr %3, align 4
  %144 = load i32, ptr %3, align 4
  %145 = add nsw i32 %144, 70
  store i32 %145, ptr %3, align 4
  %146 = load i32, ptr %3, align 4
  %147 = add nsw i32 %146, 71
  store i32 %147, ptr %3, align 4
  %148 = load i32, ptr %3, align 4
  %149 = add nsw i32 %148, 72
  store i32 %149, ptr %3, align 4
  %150 = load i32, ptr %3, align 4
  %151 = add nsw i32 %150, 73
  store i32 %151, ptr %3, align 4
  %152 = load i32, ptr %3, align 4
  %153 = add nsw i32 %152, 74
  store i32 %153, ptr %3, align 4
  %154 = load i32, ptr %3, align 4
  %155 = add nsw i32 %154, 75
  store i32 %155, ptr %3, align 4
  %156 = load i32, ptr %3, align 4
  %157 = add nsw i32 %156, 76
  store i32 %157, ptr %3, align 4
  %158 = load i32, ptr %3, align 4
  %159 = add nsw i32 %158, 77
  store i32 %159, ptr %3, align 4
  %160 = load i32, ptr %3, align 4
  %161 = add nsw i32 %160, 78
  store i32 %161, ptr %3, align 4
  %162 = load i32, ptr %3, align 4
  %163 = add nsw i32 %162, 79
  store i32 %163, ptr %3, align 4
  %164 = load i32, ptr %3, align 4
  %165 = add nsw i32 %164, 80
  store i32 %165, ptr %3, align 4
  %166 = load i32, ptr %3, align 4
  %167 = add nsw i32 %166, 81
  store i32 %167, ptr %3, align 4
  %168 = load i32, ptr %3, align 4
  %169 = add nsw i32 %168, 82
  store i32 %169, ptr %3, align 4
  %170 = load i32, ptr %3, align 4
  %171 = add nsw i32 %170, 83
  store i32 %171, ptr %3, align 4
  %172 = load i32, ptr %3, align 4
  %173 = add nsw i32 %172, 84
  store i32 %173, ptr %3, align 4
  %174 = load i32, ptr %3, align 4
  %175 = add nsw i32 %174, 85
  store i32 %175, ptr %3, align 4
  %176 = load i32, ptr %3, align 4
  %177 = add nsw i32 %176, 86
  store i32 %177, ptr %3, align 4
  %178 = load i32, ptr %3, align 4
  %179 = add nsw i32 %178, 87
  store i32 %179, ptr %3, align 4
  %180 = load i32, ptr %3, align 4
  %181 = add nsw i32 %180, 88
  store i32 %181, ptr %3, align 4
  %182 = load i32, ptr %3, align 4
  %183 = add nsw i32 %182, 89
  store i32 %183, ptr %3, align 4
  %184 = load i32, ptr %3, align 4
  %185 = add nsw i32 %184, 90
  store i32 %185, ptr %3, align 4
  %186 = load i32, ptr %3, align 4
  %187 = add nsw i32 %186, 91
  store i32 %187, ptr %3, align 4
  %188 = load i32, ptr %3, align 4
  %189 = add nsw i32 %188, 92
  store i32 %189, ptr %3, align 4
  %190 = load i32, ptr %3, align 4
  %191 = add nsw i32 %190, 93
  store i32 %191, ptr %3, align 4
  %192 = load i32, ptr %3, align 4
  %193 = add nsw i32 %192, 94
  store i32 %193, ptr %3, align 4
  %194 = load i32, ptr %3, align 4
  %195 = add nsw i32 %194, 95
  store i32 %195, ptr %3, align 4
  %196 = load i32, ptr %3, align 4
  %197 = add nsw i32 %196, 96
  store i32 %197, ptr %3, align 4
  %198 = load i32, ptr %3, align 4
  %199 = add nsw i32 %198, 97
  store i32 %199, ptr %3, align 4
  %200 = load i32, ptr %3, align 4
  %201 = add nsw i32 %200, 98
  store i32 %201, ptr %3, align 4
  %202 = load i32, ptr %3, align 4
  %203 = add nsw i32 %202, 99
  store i32 %203, ptr %3, align 4
  %204 = load i32, ptr %3, align 4
  %205 = add nsw i32 %204, 100
  store i32 %205, ptr %3, align 4
  %206 = load i32, ptr %3, align 4
  %207 = add nsw i32 %206, 101
  store i32 %207, ptr %3, align 4
  %208 = load i32, ptr %3, align 4
  %209 = add nsw i32 %208, 102
  store i32 %209, ptr %3, align 4
  %210 = load i32, ptr %3, align 4
  %211 = add nsw i32 %210, 103
  store i32 %211, ptr %3, align 4
  %212 = load i32, ptr %3, align 4
  %213 = add nsw i32 %212, 104
  store i32 %213, ptr %3, align 4
  %214 = load i32, ptr %3, align 4
  %215 = add nsw i32 %214, 105
  store i32 %215, ptr %3, align 4
  %216 = load i32, ptr %3, align 4
  %217 = add nsw i32 %216, 106
  store i32 %217, ptr %3, align 4
  %218 = load i32, ptr %3, align 4
  %219 = add nsw i32 %218, 107
  store i32 %219, ptr %3, align 4
  %220 = load i32, ptr %3, align 4
  %221 = add nsw i32 %220, 108
  store i32 %221, ptr %3, align 4
  %222 = load i32, ptr %3, align 4
  %223 = add nsw i32 %222, 109
  store i32 %223, ptr %3, align 4
  %224 = load i32, ptr %3, align 4
  %225 = add nsw i32 %224, 110
  store i32 %225, ptr %3, align 4
  %226 = load i32, ptr %3, align 4
  %227 = add nsw i32 %226, 111
  store i32 %227, ptr %3, align 4
  %228 = load i32, ptr %3, align 4
  %229 = add nsw i32 %228, 112
  store i32 %229, ptr %3, align 4
  %230 = load i32, ptr %3, align 4
  %231 = add nsw i32 %230, 113
  store i32 %231, ptr %3, align 4
  %232 = load i32, ptr %3, align 4
  %233 = add nsw i32 %232, 114
  store i32 %233, ptr %3, align 4
  %234 = load i32, ptr %3, align 4
  %235 = add nsw i32 %234, 115
  store i32 %235, ptr %3, align 4
  %236 = load i32, ptr %3, align 4
  %237 = add nsw i32 %236, 116
  store i32 %237, ptr %3, align 4
  %238 = load i32, ptr %3, align 4
  %239 = add nsw i32 %238, 117
  store i32 %239, ptr %3, align 4
  %240 = load i32, ptr %3, align 4
  %241 = add nsw i32 %240, 118
  store i32 %241, ptr %3, align 4
  %242 = load i32, ptr %3, align 4
  %243 = add nsw i32 %242, 119
  store i32 %243, ptr %3, align 4
  %244 = load i32, ptr %3, align 4
  %245 = add nsw i32 %244, 120
  store i32 %245, ptr %3, align 4
  %246 = load i32, ptr %3, align 4
  %247 = add nsw i32 %246, 121
  store i32 %247, ptr %3, align 4
  %248 = load i32, ptr %3, align 4
  %249 = add nsw i32 %248, 122
  store i32 %249, ptr %3, align 4
  %250 = load i32, ptr %3, align 4
  %251 = add nsw i32 %250, 123
  store i32 %251, ptr %3, align 4
  %252 = load i32, ptr %3, align 4
  %253 = add nsw i32 %252, 124
  store i32 %253, ptr %3, align 4
  %254 = load i32, ptr %3, align 4
  %255 = add nsw i32 %254, 125
  store i32 %255, ptr %3, align 4
  %256 = load i32, ptr %3, align 4
  %257 = add nsw i32 %256, 126
  store i32 %257, ptr %3, align 4
  %258 = load i32, ptr %3, align 4
  %259 = add nsw i32 %258, 127
  store i32 %259, ptr %3, align 4
  %260 = load i32, ptr %3, align 4
  %261 = add nsw i32 %260, 128
  store i32 %261, ptr %3, align 4
  %262 = load i32, ptr %3, align 4
  %263 = add nsw i32 %262, 129
  store i32 %263, ptr %3, align 4
  %264 = load i32, ptr %3, align 4
  %265 = add nsw i32 %264, 130
  store i32 %265, ptr %3, align 4
  %266 = load i32, ptr %3, align 4
  %267 = add nsw i32 %266, 131
  store i32 %267, ptr %3, align 4
  %268 = load i32, ptr %3, align 4
  %269 = add nsw i32 %268, 132
  store i32 %269, ptr %3, align 4
  %270 = load i32, ptr %3, align 4
  %271 = add nsw i32 %270, 133
  store i32 %271, ptr %3, align 4
  %272 = load i32, ptr %3, align 4
  %273 = add nsw i32 %272, 134
  store i32 %273, ptr %3, align 4
  %274 = load i32, ptr %3, align 4
  %275 = add nsw i32 %274, 135
  store i32 %275, ptr %3, align 4
  %276 = load i32, ptr %3, align 4
  %277 = add nsw i32 %276, 136
  store i32 %277, ptr %3, align 4
  %278 = load i32, ptr %3, align 4
  %279 = add nsw i32 %278, 137
  store i32 %279, ptr %3, align 4
  %280 = load i32, ptr %3, align 4
  %281 = add nsw i32 %280, 138
  store i32 %281, ptr %3, align 4
  %282 = load i32, ptr %3, align 4
  %283 = add nsw i32 %282, 139
  store i32 %283, ptr %3, align 4
  %284 = load i32, ptr %3, align 4
  %285 = add nsw i32 %284, 140
  store i32 %285, ptr %3, align 4
  %286 = load i32, ptr %3, align 4
  %287 = add nsw i32 %286, 141
  store i32 %287, ptr %3, align 4
  %288 = load i32, ptr %3, align 4
  %289 = add nsw i32 %288, 142
  store i32 %289, ptr %3, align 4
  %290 = load i32, ptr %3, align 4
  %291 = add nsw i32 %290, 143
  store i32 %291, ptr %3, align 4
  %292 = load i32, ptr %3, align 4
  %293 = add nsw i32 %292, 144
  store i32 %293, ptr %3, align 4
  %294 = load i32, ptr %3, align 4
  %295 = add nsw i32 %294, 145
  store i32 %295, ptr %3, align 4
  %296 = load i32, ptr %3, align 4
  %297 = add nsw i32 %296, 146
  store i32 %297, ptr %3, align 4
  %298 = load i32, ptr %3, align 4
  %299 = add nsw i32 %298, 147
  store i32 %299, ptr %3, align 4
  %300 = load i32, ptr %3, align 4
  %301 = add nsw i32 %300, 148
  store i32 %301, ptr %3, align 4
  %302 = load i32, ptr %3, align 4
  %303 = add nsw i32 %302, 149
  store i32 %303, ptr %3, align 4
  %304 = load i32, ptr %3, align 4
  %305 = add nsw i32 %304, 150
  store i32 %305, ptr %3, align 4
  %306 = load i32, ptr %3, align 4
  %307 = add nsw i32 %306, 151
  store i32 %307, ptr %3, align 4
  %308 = load i32, ptr %3, align 4
  %309 = add nsw i32 %308, 152
  store i32 %309, ptr %3, align 4
  %310 = load i32, ptr %3, align 4
  %311 = add nsw i32 %310, 153
  store i32 %311, ptr %3, align 4
  %312 = load i32, ptr %3, align 4
  %313 = add nsw i32 %312, 154
  store i32 %313, ptr %3, align 4
  %314 = load i32, ptr %3, align 4
  %315 = add nsw i32 %314, 155
  store i32 %315, ptr %3, align 4
  %316 = load i32, ptr %3, align 4
  %317 = add nsw i32 %316, 156
  store i32 %317, ptr %3, align 4
  %318 = load i32, ptr %3, align 4
  %319 = add nsw i32 %318, 157
  store i32 %319, ptr %3, align 4
  %320 = load i32, ptr %3, align 4
  %321 = add nsw i32 %320, 158
  store i32 %321, ptr %3, align 4
  %322 = load i32, ptr %3, align 4
  %323 = add nsw i32 %322, 159
  store i32 %323, ptr %3, align 4
  %324 = load i32, ptr %3, align 4
  %325 = add nsw i32 %324, 160
  store i32 %325, ptr %3, align 4
  %326 = load i32, ptr %3, align 4
  %327 = add nsw i32 %326, 161
  store i32 %327, ptr %3, align 4
  %328 = load i32, ptr %3, align 4
  %329 = add nsw i32 %328, 162
  store i32 %329, ptr %3, align 4
  %330 = load i32, ptr %3, align 4
  %331 = add nsw i32 %330, 163
  store i32 %331, ptr %3, align 4
  %332 = load i32, ptr %3, align 4
  %333 = add nsw i32 %332, 164
  store i32 %333, ptr %3, align 4
  %334 = load i32, ptr %3, align 4
  %335 = add nsw i32 %334, 165
  store i32 %335, ptr %3, align 4
  %336 = load i32, ptr %3, align 4
  %337 = add nsw i32 %336, 166
  store i32 %337, ptr %3, align 4
  %338 = load i32, ptr %3, align 4
  %339 = add nsw i32 %338, 167
  store i32 %339, ptr %3, align 4
  %340 = load i32, ptr %3, align 4
  %341 = add nsw i32 %340, 168
  store i32 %341, ptr %3, align 4
  %342 = load i32, ptr %3, align 4
  %343 = add nsw i32 %342, 169
  store i32 %343, ptr %3, align 4
  %344 = load i32, ptr %3, align 4
  %345 = add nsw i32 %344, 170
  store i32 %345, ptr %3, align 4
  %346 = load i32, ptr %3, align 4
  %347 = add nsw i32 %346, 171
  store i32 %347, ptr %3, align 4
  %348 = load i32, ptr %3, align 4
  %349 = add nsw i32 %348, 172
  store i32 %349, ptr %3, align 4
  %350 = load i32, ptr %3, align 4
  %351 = add nsw i32 %350, 173
  store i32 %351, ptr %3, align 4
  %352 = load i32, ptr %3, align 4
  %353 = add nsw i32 %352, 174
  store i32 %353, ptr %3, align 4
  %354 = load i32, ptr %3, align 4
  %355 = add nsw i32 %354, 175
  store i32 %355, ptr %3, align 4
  %356 = load i32, ptr %3, align 4
  %357 = add nsw i32 %356, 176
  store i32 %357, ptr %3, align 4
  %358 = load i32, ptr %3, align 4
  %359 = add nsw i32 %358, 177
  store i32 %359, ptr %3, align 4
  %360 = load i32, ptr %3, align 4
  %361 = add nsw i32 %360, 178
  store i32 %361, ptr %3, align 4
  %362 = load i32, ptr %3, align 4
  %363 = add nsw i32 %362, 179
  store i32 %363, ptr %3, align 4
  %364 = load i32, ptr %3, align 4
  %365 = add nsw i32 %364, 180
  store i32 %365, ptr %3, align 4
  %366 = load i32, ptr %3, align 4
  %367 = add nsw i32 %366, 181
  store i32 %367, ptr %3, align 4
  %368 = load i32, ptr %3, align 4
  %369 = add nsw i32 %368, 182
  store i32 %369, ptr %3, align 4
  %370 = load i32, ptr %3, align 4
  %371 = add nsw i32 %370, 183
  store i32 %371, ptr %3, align 4
  %372 = load i32, ptr %3, align 4
  %373 = add nsw i32 %372, 184
  store i32 %373, ptr %3, align 4
  %374 = load i32, ptr %3, align 4
  %375 = add nsw i32 %374, 185
  store i32 %375, ptr %3, align 4
  %376 = load i32, ptr %3, align 4
  %377 = add nsw i32 %376, 186
  store i32 %377, ptr %3, align 4
  %378 = load i32, ptr %3, align 4
  %379 = add nsw i32 %378, 187
  store i32 %379, ptr %3, align 4
  %380 = load i32, ptr %3, align 4
  %381 = add nsw i32 %380, 188
  store i32 %381, ptr %3, align 4
  %382 = load i32, ptr %3, align 4
  %383 = add nsw i32 %382, 189
  store i32 %383, ptr %3, align 4
  %384 = load i32, ptr %3, align 4
  %385 = add nsw i32 %384, 190
  store i32 %385, ptr %3, align 4
  %386 = load i32, ptr %3, align 4
  %387 = add nsw i32 %386, 191
  store i32 %387, ptr %3, align 4
  %388 = load i32, ptr %3, align 4
  %389 = add nsw i32 %388, 192
  store i32 %389, ptr %3, align 4
  %390 = load i32, ptr %3, align 4
  %391 = add nsw i32 %390, 193
  store i32 %391, ptr %3, align 4
  %392 = load i32, ptr %3, align 4
  %393 = add nsw i32 %392, 194
  store i32 %393, ptr %3, align 4
  %394 = load i32, ptr %3, align 4
  %395 = add nsw i32 %394, 195
  store i32 %395, ptr %3, align 4
  %396 = load i32, ptr %3, align 4
  %397 = add nsw i32 %396, 196
  store i32 %397, ptr %3, align 4
  %398 = load i32, ptr %3, align 4
  %399 = add nsw i32 %398, 197
  store i32 %399, ptr %3, align 4
  %400 = load i32, ptr %3, align 4
  %401 = add nsw i32 %400, 198
  store i32 %401, ptr %3, align 4
  %402 = load i32, ptr %3, align 4
  %403 = add nsw i32 %402, 199
  store i32 %403, ptr %3, align 4
  %404 = load i32, ptr %3, align 4
  %405 = add nsw i32 %404, 200
  store i32 %405, ptr %3, align 4
  %406 = load i32, ptr %3, align 4
  %407 = add nsw i32 %406, 201
  store i32 %407, ptr %3, align 4
  %408 = load i32, ptr %3, align 4
  %409 = add nsw i32 %408, 202
  store i32 %409, ptr %3, align 4
  %410 = load i32, ptr %3, align 4
  %411 = add nsw i32 %410, 203
  store i32 %411, ptr %3, align 4
  %412 = load i32, ptr %3, align 4
  %413 = add nsw i32 %412, 204
  store i32 %413, ptr %3, align 4
  %414 = load i32, ptr %3, align 4
  %415 = add nsw i32 %414, 205
  store i32 %415, ptr %3, align 4
  %416 = load i32, ptr %3, align 4
  %417 = add nsw i32 %416, 206
  store i32 %417, ptr %3, align 4
  %418 = load i32, ptr %3, align 4
  %419 = add nsw i32 %418, 207
  store i32 %419, ptr %3, align 4
  %420 = load i32, ptr %3, align 4
  %421 = add nsw i32 %420, 208
  store i32 %421, ptr %3, align 4
  %422 = load i32, ptr %3, align 4
  %423 = add nsw i32 %422, 209
  store i32 %423, ptr %3, align 4
  %424 = load i32, ptr %3, align 4
  %425 = add nsw i32 %424, 210
  store i32 %425, ptr %3, align 4
  %426 = load i32, ptr %3, align 4
  %427 = add nsw i32 %426, 211
  store i32 %427, ptr %3, align 4
  %428 = load i32, ptr %3, align 4
  %429 = add nsw i32 %428, 212
  store i32 %429, ptr %3, align 4
  %430 = load i32, ptr %3, align 4
  %431 = add nsw i32 %430, 213
  store i32 %431, ptr %3, align 4
  %432 = load i32, ptr %3, align 4
  %433 = add nsw i32 %432, 214
  store i32 %433, ptr %3, align 4
  %434 = load i32, ptr %3, align 4
  %435 = add nsw i32 %434, 215
  store i32 %435, ptr %3, align 4
  %436 = load i32, ptr %3, align 4
  %437 = add nsw i32 %436, 216
  store i32 %437, ptr %3, align 4
  %438 = load i32, ptr %3, align 4
  %439 = add nsw i32 %438, 217
  store i32 %439, ptr %3, align 4
  %440 = load i32, ptr %3, align 4
  %441 = add nsw i32 %440, 218
  store i32 %441, ptr %3, align 4
  %442 = load i32, ptr %3, align 4
  %443 = add nsw i32 %442, 219
  store i32 %443, ptr %3, align 4
  %444 = load i32, ptr %3, align 4
  %445 = add nsw i32 %444, 220
  store i32 %445, ptr %3, align 4
  %446 = load i32, ptr %3, align 4
  %447 = add nsw i32 %446, 221
  store i32 %447, ptr %3, align 4
  %448 = load i32, ptr %3, align 4
  %449 = add nsw i32 %448, 222
  store i32 %449, ptr %3, align 4
  %450 = load i32, ptr %3, align 4
  %451 = add nsw i32 %450, 223
  store i32 %451, ptr %3, align 4
  %452 = load i32, ptr %3, align 4
  %453 = add nsw i32 %452, 224
  store i32 %453, ptr %3, align 4
  %454 = load i32, ptr %3, align 4
  %455 = add nsw i32 %454, 225
  store i32 %455, ptr %3, align 4
  %456 = load i32, ptr %3, align 4
  %457 = add nsw i32 %456, 226
  store i32 %457, ptr %3, align 4
  %458 = load i32, ptr %3, align 4
  %459 = add nsw i32 %458, 227
  store i32 %459, ptr %3, align 4
  %460 = load i32, ptr %3, align 4
  %461 = add nsw i32 %460, 228
  store i32 %461, ptr %3, align 4
  %462 = load i32, ptr %3, align 4
  %463 = add nsw i32 %462, 229
  store i32 %463, ptr %3, align 4
  %464 = load i32, ptr %3, align 4
  %465 = add nsw i32 %464, 230
  store i32 %465, ptr %3, align 4
  %466 = load i32, ptr %3, align 4
  %467 = add nsw i32 %466, 231
  store i32 %467, ptr %3, align 4
  %468 = load i32, ptr %3, align 4
  %469 = add nsw i32 %468, 232
  store i32 %469, ptr %3, align 4
  %470 = load i32, ptr %3, align 4
  %471 = add nsw i32 %470, 233
  store i32 %471, ptr %3, align 4
  %472 = load i32, ptr %3, align 4
  %473 = add nsw i32 %472, 234
  store i32 %473, ptr %3, align 4
  %474 = load i32, ptr %3, align 4
  %475 = add nsw i32 %474, 235
  store i32 %475, ptr %3, align 4
  %476 = load i32, ptr %3, align 4
  %477 = add nsw i32 %476, 236
  store i32 %477, ptr %3, align 4
  %478 = load i32, ptr %3, align 4
  %479 = add nsw i32 %478, 237
  store i32 %479, ptr %3, align 4
  %480 = load i32, ptr %3, align 4
  %481 = add nsw i32 %480, 238
  store i32 %481, ptr %3, align 4
  %482 = load i32, ptr %3, align 4
  %483 = add nsw i32 %482, 239
  store i32 %483, ptr %3, align 4
  %484 = load i32, ptr %3, align 4
  %485 = add nsw i32 %484, 240
  store i32 %485, ptr %3, align 4
  %486 = load i32, ptr %3, align 4
  %487 = add nsw i32 %486, 241
  store i32 %487, ptr %3, align 4
  %488 = load i32, ptr %3, align 4
  %489 = add nsw i32 %488, 242
  store i32 %489, ptr %3, align 4
  %490 = load i32, ptr %3, align 4
  %491 = add nsw i32 %490, 243
  store i32 %491, ptr %3, align 4
  %492 = load i32, ptr %3, align 4
  %493 = add nsw i32 %492, 244
  store i32 %493, ptr %3, align 4
  %494 = load i32, ptr %3, align 4
  %495 = add nsw i32 %494, 245
  store i32 %495, ptr %3, align 4
  %496 = load i32, ptr %3, align 4
  %497 = add nsw i32 %496, 246
  store i32 %497, ptr %3, align 4
  %498 = load i32, ptr %3, align 4
  %499 = add nsw i32 %498, 247
  store i32 %499, ptr %3, align 4
  %500 = load i32, ptr %3, align 4
  %501 = add nsw i32 %500, 248
  store i32 %501, ptr %3, align 4
  %502 = load i32, ptr %3, align 4
  %503 = add nsw i32 %502, 249
  store i32 %503, ptr %3, align 4
  %504 = load i32, ptr %3, align 4
  %505 = add nsw i32 %504, 250
  store i32 %505, ptr %3, align 4
  %506 = load i32, ptr %3, align 4
  %507 = add nsw i32 %506, 251
  store i32 %507, ptr %3, align 4
  %508 = load i32, ptr %3, align 4
  %509 = add nsw i32 %508, 252
  store i32 %509, ptr %3, align 4
  %510 = load i32, ptr %3, align 4
  %511 = add nsw i32 %510, 253
  store i32 %511, ptr %3, align 4
  %512 = load i32, ptr %3, align 4
  %513 = add nsw i32 %512, 254
  store i32 %513, ptr %3, align 4
  %514 = load i32, ptr %3, align 4
  %515 = add nsw i32 %514, 255
  store i32 %515, ptr %3, align 4
  %516 = load i32, ptr %3, align 4
  %517 = add nsw i32 %516, 256
  store i32 %517, ptr %3, align 4
  %518 = load i32, ptr %3, align 4
  %519 = add nsw i32 %518, 257
  store i32 %519, ptr %3, align 4
  %520 = load i32, ptr %3, align 4
  %521 = add nsw i32 %520, 258
  store i32 %521, ptr %3, align 4
  %522 = load i32, ptr %3, align 4
  %523 = add nsw i32 %522, 259
  store i32 %523, ptr %3, align 4
  %524 = load i32, ptr %3, align 4
  %525 = add nsw i32 %524, 260
  store i32 %525, ptr %3, align 4
  %526 = load i32, ptr %3, align 4
  %527 = add nsw i32 %526, 261
  store i32 %527, ptr %3, align 4
  %528 = load i32, ptr %3, align 4
  %529 = add nsw i32 %528, 262
  store i32 %529, ptr %3, align 4
  %530 = load i32, ptr %3, align 4
  %531 = add nsw i32 %530, 263
  store i32 %531, ptr %3, align 4
  %532 = load i32, ptr %3, align 4
  %533 = add nsw i32 %532, 264
  store i32 %533, ptr %3, align 4
  %534 = load i32, ptr %3, align 4
  %535 = add nsw i32 %534, 265
  store i32 %535, ptr %3, align 4
  %536 = load i32, ptr %3, align 4
  %537 = add nsw i32 %536, 266
  store i32 %537, ptr %3, align 4
  %538 = load i32, ptr %3, align 4
  %539 = add nsw i32 %538, 267
  store i32 %539, ptr %3, align 4
  %540 = load i32, ptr %3, align 4
  %541 = add nsw i32 %540, 268
  store i32 %541, ptr %3, align 4
  %542 = load i32, ptr %3, align 4
  %543 = add nsw i32 %542, 269
  store i32 %543, ptr %3, align 4
  %544 = load i32, ptr %3, align 4
  %545 = add nsw i32 %544, 270
  store i32 %545, ptr %3, align 4
  %546 = load i32, ptr %3, align 4
  %547 = add nsw i32 %546, 271
  store i32 %547, ptr %3, align 4
  %548 = load i32, ptr %3, align 4
  %549 = add nsw i32 %548, 272
  store i32 %549, ptr %3, align 4
  %550 = load i32, ptr %3, align 4
  %551 = add nsw i32 %550, 273
  store i32 %551, ptr %3, align 4
  %552 = load i32, ptr %3, align 4
  %553 = add nsw i32 %552, 274
  store i32 %553, ptr %3, align 4
  %554 = load i32, ptr %3, align 4
  %555 = add nsw i32 %554, 275
  store i32 %555, ptr %3, align 4
  %556 = load i32, ptr %3, align 4
  %557 = add nsw i32 %556, 276
  store i32 %557, ptr %3, align 4
  %558 = load i32, ptr %3, align 4
  %559 = add nsw i32 %558, 277
  store i32 %559, ptr %3, align 4
  %560 = load i32, ptr %3, align 4
  %561 = add nsw i32 %560, 278
  store i32 %561, ptr %3, align 4
  %562 = load i32, ptr %3, align 4
  %563 = add nsw i32 %562, 279
  store i32 %563, ptr %3, align 4
  %564 = load i32, ptr %3, align 4
  %565 = add nsw i32 %564, 280
  store i32 %565, ptr %3, align 4
  %566 = load i32, ptr %3, align 4
  %567 = add nsw i32 %566, 281
  store i32 %567, ptr %3, align 4
  %568 = load i32, ptr %3, align 4
  %569 = add nsw i32 %568, 282
  store i32 %569, ptr %3, align 4
  %570 = load i32, ptr %3, align 4
  %571 = add nsw i32 %570, 283
  store i32 %571, ptr %3, align 4
  %572 = load i32, ptr %3, align 4
  %573 = add nsw i32 %572, 284
  store i32 %573, ptr %3, align 4
  %574 = load i32, ptr %3, align 4
  %575 = add nsw i32 %574, 285
  store i32 %575, ptr %3, align 4
  %576 = load i32, ptr %3, align 4
  %577 = add nsw i32 %576, 286
  store i32 %577, ptr %3, align 4
  %578 = load i32, ptr %3, align 4
  %579 = add nsw i32 %578, 287
  store i32 %579, ptr %3, align 4
  %580 = load i32, ptr %3, align 4
  %581 = add nsw i32 %580, 288
  store i32 %581, ptr %3, align 4
  %582 = load i32, ptr %3, align 4
  %583 = add nsw i32 %582, 289
  store i32 %583, ptr %3, align 4
  %584 = load i32, ptr %3, align 4
  %585 = add nsw i32 %584, 290
  store i32 %585, ptr %3, align 4
  %586 = load i32, ptr %3, align 4
  %587 = add nsw i32 %586, 291
  store i32 %587, ptr %3, align 4
  %588 = load i32, ptr %3, align 4
  %589 = add nsw i32 %588, 292
  store i32 %589, ptr %3, align 4
  %590 = load i32, ptr %3, align 4
  %591 = add nsw i32 %590, 293
  store i32 %591, ptr %3, align 4
  %592 = load i32, ptr %3, align 4
  %593 = add nsw i32 %592, 294
  store i32 %593, ptr %3, align 4
  %594 = load i32, ptr %3, align 4
  %595 = add nsw i32 %594, 295
  store i32 %595, ptr %3, align 4
  %596 = load i32, ptr %3, align 4
  %597 = add nsw i32 %596, 296
  store i32 %597, ptr %3, align 4
  %598 = load i32, ptr %3, align 4
  %599 = add nsw i32 %598, 297
  store i32 %599, ptr %3, align 4
  %600 = load i32, ptr %3, align 4
  %601 = add nsw i32 %600, 298
  store i32 %601, ptr %3, align 4
  %602 = load i32, ptr %3, align 4
  %603 = add nsw i32 %602, 299
  store i32 %603, ptr %3, align 4
  %604 = load i32, ptr %3, align 4
  %605 = add nsw i32 %604, 300
  store i32 %605, ptr %3, align 4
  %606 = load i32, ptr %3, align 4
  %607 = add nsw i32 %606, 301
  store i32 %607, ptr %3, align 4
  %608 = load i32, ptr %3, align 4
  %609 = add nsw i32 %608, 302
  store i32 %609, ptr %3, align 4
  %610 = load i32, ptr %3, align 4
  %611 = add nsw i32 %610, 303
  store i32 %611, ptr %3, align 4
  %612 = load i32, ptr %3, align 4
  %613 = add nsw i32 %612, 304
  store i32 %613, ptr %3, align 4
  %614 = load i32, ptr %3, align 4
  %615 = add nsw i32 %614, 305
  store i32 %615, ptr %3, align 4
  %616 = load i32, ptr %3, align 4
  %617 = add nsw i32 %616, 306
  store i32 %617, ptr %3, align 4
  %618 = load i32, ptr %3, align 4
  %619 = add nsw i32 %618, 307
  store i32 %619, ptr %3, align 4
  %620 = load i32, ptr %3, align 4
  %621 = add nsw i32 %620, 308
  store i32 %621, ptr %3, align 4
  %622 = load i32, ptr %3, align 4
  %623 = add nsw i32 %622, 309
  store i32 %623, ptr %3, align 4
  %624 = load i32, ptr %3, align 4
  %625 = add nsw i32 %624, 310
  store i32 %625, ptr %3, align 4
  %626 = load i32, ptr %3, align 4
  %627 = add nsw i32 %626, 311
  store i32 %627, ptr %3, align 4
  %628 = load i32, ptr %3, align 4
  %629 = add nsw i32 %628, 312
  store i32 %629, ptr %3, align 4
  %630 = load i32, ptr %3, align 4
  %631 = add nsw i32 %630, 313
  store i32 %631, ptr %3, align 4
  %632 = load i32, ptr %3, align 4
  %633 = add nsw i32 %632, 314
  store i32 %633, ptr %3, align 4
  %634 = load i32, ptr %3, align 4
  %635 = add nsw i32 %634, 315
  store i32 %635, ptr %3, align 4
  %636 = load i32, ptr %3, align 4
  %637 = add nsw i32 %636, 316
  store i32 %637, ptr %3, align 4
  %638 = load i32, ptr %3, align 4
  %639 = add nsw i32 %638, 317
  store i32 %639, ptr %3, align 4
  %640 = load i32, ptr %3, align 4
  %641 = add nsw i32 %640, 318
  store i32 %641, ptr %3, align 4
  %642 = load i32, ptr %3, align 4
  %643 = add nsw i32 %642, 319
  store i32 %643, ptr %3, align 4
  %644 = load i32, ptr %3, align 4
  %645 = add nsw i32 %644, 320
  store i32 %645, ptr %3, align 4
  %646 = load i32, ptr %3, align 4
  %647 = add nsw i32 %646, 321
  store i32 %647, ptr %3, align 4
  %648 = load i32, ptr %3, align 4
  %649 = add nsw i32 %648, 322
  store i32 %649, ptr %3, align 4
  %650 = load i32, ptr %3, align 4
  %651 = add nsw i32 %650, 323
  store i32 %651, ptr %3, align 4
  %652 = load i32, ptr %3, align 4
  %653 = add nsw i32 %652, 324
  store i32 %653, ptr %3, align 4
  %654 = load i32, ptr %3, align 4
  %655 = add nsw i32 %654, 325
  store i32 %655, ptr %3, align 4
  %656 = load i32, ptr %3, align 4
  %657 = add nsw i32 %656, 326
  store i32 %657, ptr %3, align 4
  %658 = load i32, ptr %3, align 4
  %659 = add nsw i32 %658, 327
  store i32 %659, ptr %3, align 4
  %660 = load i32, ptr %3, align 4
  %661 = add nsw i32 %660, 328
  store i32 %661, ptr %3, align 4
  %662 = load i32, ptr %3, align 4
  %663 = add nsw i32 %662, 329
  store i32 %663, ptr %3, align 4
  %664 = load i32, ptr %3, align 4
  %665 = add nsw i32 %664, 330
  store i32 %665, ptr %3, align 4
  %666 = load i32, ptr %3, align 4
  %667 = add nsw i32 %666, 331
  store i32 %667, ptr %3, align 4
  %668 = load i32, ptr %3, align 4
  %669 = add nsw i32 %668, 332
  store i32 %669, ptr %3, align 4
  %670 = load i32, ptr %3, align 4
  %671 = add nsw i32 %670, 333
  store i32 %671, ptr %3, align 4
  %672 = load i32, ptr %3, align 4
  %673 = add nsw i32 %672, 334
  store i32 %673, ptr %3, align 4
  %674 = load i32, ptr %3, align 4
  %675 = add nsw i32 %674, 335
  store i32 %675, ptr %3, align 4
  %676 = load i32, ptr %3, align 4
  %677 = add nsw i32 %676, 336
  store i32 %677, ptr %3, align 4
  %678 = load i32, ptr %3, align 4
  %679 = add nsw i32 %678, 337
  store i32 %679, ptr %3, align 4
  %680 = load i32, ptr %3, align 4
  %681 = add nsw i32 %680, 338
  store i32 %681, ptr %3, align 4
  %682 = load i32, ptr %3, align 4
  %683 = add nsw i32 %682, 339
  store i32 %683, ptr %3, align 4
  %684 = load i32, ptr %3, align 4
  %685 = add nsw i32 %684, 340
  store i32 %685, ptr %3, align 4
  %686 = load i32, ptr %3, align 4
  %687 = add nsw i32 %686, 341
  store i32 %687, ptr %3, align 4
  %688 = load i32, ptr %3, align 4
  %689 = add nsw i32 %688, 342
  store i32 %689, ptr %3, align 4
  %690 = load i32, ptr %3, align 4
  %691 = add nsw i32 %690, 343
  store i32 %691, ptr %3, align 4
  %692 = load i32, ptr %3, align 4
  %693 = add nsw i32 %692, 344
  store i32 %693, ptr %3, align 4
  %694 = load i32, ptr %3, align 4
  %695 = add nsw i32 %694, 345
  store i32 %695, ptr %3, align 4
  %696 = load i32, ptr %3, align 4
  %697 = add nsw i32 %696, 346
  store i32 %697, ptr %3, align 4
  %698 = load i32, ptr %3, align 4
  %699 = add nsw i32 %698, 347
  store i32 %699, ptr %3, align 4
  %700 = load i32, ptr %3, align 4
  %701 = add nsw i32 %700, 348
  store i32 %701, ptr %3, align 4
  %702 = load i32, ptr %3, align 4
  %703 = add nsw i32 %702, 349
  store i32 %703, ptr %3, align 4
  %704 = load i32, ptr %3, align 4
  %705 = add nsw i32 %704, 350
  store i32 %705, ptr %3, align 4
  %706 = load i32, ptr %3, align 4
  %707 = add nsw i32 %706, 351
  store i32 %707, ptr %3, align 4
  %708 = load i32, ptr %3, align 4
  %709 = add nsw i32 %708, 352
  store i32 %709, ptr %3, align 4
  %710 = load i32, ptr %3, align 4
  %711 = add nsw i32 %710, 353
  store i32 %711, ptr %3, align 4
  %712 = load i32, ptr %3, align 4
  %713 = add nsw i32 %712, 354
  store i32 %713, ptr %3, align 4
  %714 = load i32, ptr %3, align 4
  %715 = add nsw i32 %714, 355
  store i32 %715, ptr %3, align 4
  %716 = load i32, ptr %3, align 4
  %717 = add nsw i32 %716, 356
  store i32 %717, ptr %3, align 4
  %718 = load i32, ptr %3, align 4
  %719 = add nsw i32 %718, 357
  store i32 %719, ptr %3, align 4
  %720 = load i32, ptr %3, align 4
  %721 = add nsw i32 %720, 358
  store i32 %721, ptr %3, align 4
  %722 = load i32, ptr %3, align 4
  %723 = add nsw i32 %722, 359
  store i32 %723, ptr %3, align 4
  %724 = load i32, ptr %3, align 4
  %725 = add nsw i32 %724, 360
  store i32 %725, ptr %3, align 4
  %726 = load i32, ptr %3, align 4
  %727 = add nsw i32 %726, 361
  store i32 %727, ptr %3, align 4
  %728 = load i32, ptr %3, align 4
  %729 = add nsw i32 %728, 362
  store i32 %729, ptr %3, align 4
  %730 = load i32, ptr %3, align 4
  %731 = add nsw i32 %730, 363
  store i32 %731, ptr %3, align 4
  %732 = load i32, ptr %3, align 4
  %733 = add nsw i32 %732, 364
  store i32 %733, ptr %3, align 4
  %734 = load i32, ptr %3, align 4
  %735 = add nsw i32 %734, 365
  store i32 %735, ptr %3, align 4
  %736 = load i32, ptr %3, align 4
  %737 = add nsw i32 %736, 366
  store i32 %737, ptr %3, align 4
  %738 = load i32, ptr %3, align 4
  %739 = add nsw i32 %738, 367
  store i32 %739, ptr %3, align 4
  %740 = load i32, ptr %3, align 4
  %741 = add nsw i32 %740, 368
  store i32 %741, ptr %3, align 4
  %742 = load i32, ptr %3, align 4
  %743 = add nsw i32 %742, 369
  store i32 %743, ptr %3, align 4
  %744 = load i32, ptr %3, align 4
  %745 = add nsw i32 %744, 370
  store i32 %745, ptr %3, align 4
  %746 = load i32, ptr %3, align 4
  %747 = add nsw i32 %746, 371
  store i32 %747, ptr %3, align 4
  %748 = load i32, ptr %3, align 4
  %749 = add nsw i32 %748, 372
  store i32 %749, ptr %3, align 4
  %750 = load i32, ptr %3, align 4
  %751 = add nsw i32 %750, 373
  store i32 %751, ptr %3, align 4
  %752 = load i32, ptr %3, align 4
  %753 = add nsw i32 %752, 374
  store i32 %753, ptr %3, align 4
  %754 = load i32, ptr %3, align 4
  %755 = add nsw i32 %754, 375
  store i32 %755, ptr %3, align 4
  %756 = load i32, ptr %3, align 4
  %757 = add nsw i32 %756, 376
  store i32 %757, ptr %3, align 4
  %758 = load i32, ptr %3, align 4
  %759 = add nsw i32 %758, 377
  store i32 %759, ptr %3, align 4
  %760 = load i32, ptr %3, align 4
  %761 = add nsw i32 %760, 378
  store i32 %761, ptr %3, align 4
  %762 = load i32, ptr %3, align 4
  %763 = add nsw i32 %762, 379
  store i32 %763, ptr %3, align 4
  %764 = load i32, ptr %3, align 4
  %765 = add nsw i32 %764, 380
  store i32 %765, ptr %3, align 4
  %766 = load i32, ptr %3, align 4
  %767 = add nsw i32 %766, 381
  store i32 %767, ptr %3, align 4
  %768 = load i32, ptr %3, align 4
  %769 = add nsw i32 %768, 382
  store i32 %769, ptr %3, align 4
  %770 = load i32, ptr %3, align 4
  %771 = add nsw i32 %770, 383
  store i32 %771, ptr %3, align 4
  %772 = load i32, ptr %3, align 4
  %773 = add nsw i32 %772, 384
  store i32 %773, ptr %3, align 4
  %774 = load i32, ptr %3, align 4
  %775 = add nsw i32 %774, 385
  store i32 %775, ptr %3, align 4
  %776 = load i32, ptr %3, align 4
  %777 = add nsw i32 %776, 386
  store i32 %777, ptr %3, align 4
  %778 = load i32, ptr %3, align 4
  %779 = add nsw i32 %778, 387
  store i32 %779, ptr %3, align 4
  %780 = load i32, ptr %3, align 4
  %781 = add nsw i32 %780, 388
  store i32 %781, ptr %3, align 4
  %782 = load i32, ptr %3, align 4
  %783 = add nsw i32 %782, 389
  store i32 %783, ptr %3, align 4
  %784 = load i32, ptr %3, align 4
  %785 = add nsw i32 %784, 390
  store i32 %785, ptr %3, align 4
  %786 = load i32, ptr %3, align 4
  %787 = add nsw i32 %786, 391
  store i32 %787, ptr %3, align 4
  %788 = load i32, ptr %3, align 4
  %789 = add nsw i32 %788, 392
  store i32 %789, ptr %3, align 4
  %790 = load i32, ptr %3, align 4
  %791 = add nsw i32 %790, 393
  store i32 %791, ptr %3, align 4
  %792 = load i32, ptr %3, align 4
  %793 = add nsw i32 %792, 394
  store i32 %793, ptr %3, align 4
  %794 = load i32, ptr %3, align 4
  %795 = add nsw i32 %794, 395
  store i32 %795, ptr %3, align 4
  %796 = load i32, ptr %3, align 4
  %797 = add nsw i32 %796, 396
  store i32 %797, ptr %3, align 4
  %798 = load i32, ptr %3, align 4
  %799 = add nsw i32 %798, 397
  store i32 %799, ptr %3, align 4
  %800 = load i32, ptr %3, align 4
  %801 = add nsw i32 %800, 398
  store i32 %801, ptr %3, align 4
  %802 = load i32, ptr %3, align 4
  %803 = add nsw i32 %802, 399
  store i32 %803, ptr %3, align 4
  %804 = load i32, ptr %3, align 4
  %805 = add nsw i32 %804, 400
  store i32 %805, ptr %3, align 4
  %806 = load i32, ptr %3, align 4
  %807 = add nsw i32 %806, 401
  store i32 %807, ptr %3, align 4
  %808 = load i32, ptr %3, align 4
  %809 = add nsw i32 %808, 402
  store i32 %809, ptr %3, align 4
  %810 = load i32, ptr %3, align 4
  %811 = add nsw i32 %810, 403
  store i32 %811, ptr %3, align 4
  %812 = load i32, ptr %3, align 4
  %813 = add nsw i32 %812, 404
  store i32 %813, ptr %3, align 4
  %814 = load i32, ptr %3, align 4
  %815 = add nsw i32 %814, 405
  store i32 %815, ptr %3, align 4
  %816 = load i32, ptr %3, align 4
  %817 = add nsw i32 %816, 406
  store i32 %817, ptr %3, align 4
  %818 = load i32, ptr %3, align 4
  %819 = add nsw i32 %818, 407
  store i32 %819, ptr %3, align 4
  %820 = load i32, ptr %3, align 4
  %821 = add nsw i32 %820, 408
  store i32 %821, ptr %3, align 4
  %822 = load i32, ptr %3, align 4
  %823 = add nsw i32 %822, 409
  store i32 %823, ptr %3, align 4
  %824 = load i32, ptr %3, align 4
  %825 = add nsw i32 %824, 410
  store i32 %825, ptr %3, align 4
  %826 = load i32, ptr %3, align 4
  %827 = add nsw i32 %826, 411
  store i32 %827, ptr %3, align 4
  %828 = load i32, ptr %3, align 4
  %829 = add nsw i32 %828, 412
  store i32 %829, ptr %3, align 4
  %830 = load i32, ptr %3, align 4
  %831 = add nsw i32 %830, 413
  store i32 %831, ptr %3, align 4
  %832 = load i32, ptr %3, align 4
  %833 = add nsw i32 %832, 414
  store i32 %833, ptr %3, align 4
  %834 = load i32, ptr %3, align 4
  %835 = add nsw i32 %834, 415
  store i32 %835, ptr %3, align 4
  %836 = load i32, ptr %3, align 4
  %837 = add nsw i32 %836, 416
  store i32 %837, ptr %3, align 4
  %838 = load i32, ptr %3, align 4
  %839 = add nsw i32 %838, 417
  store i32 %839, ptr %3, align 4
  %840 = load i32, ptr %3, align 4
  %841 = add nsw i32 %840, 418
  store i32 %841, ptr %3, align 4
  %842 = load i32, ptr %3, align 4
  %843 = add nsw i32 %842, 419
  store i32 %843, ptr %3, align 4
  %844 = load i32, ptr %3, align 4
  %845 = add nsw i32 %844, 420
  store i32 %845, ptr %3, align 4
  %846 = load i32, ptr %3, align 4
  %847 = add nsw i32 %846, 421
  store i32 %847, ptr %3, align 4
  %848 = load i32, ptr %3, align 4
  %849 = add nsw i32 %848, 422
  store i32 %849, ptr %3, align 4
  %850 = load i32, ptr %3, align 4
  %851 = add nsw i32 %850, 423
  store i32 %851, ptr %3, align 4
  %852 = load i32, ptr %3, align 4
  %853 = add nsw i32 %852, 424
  store i32 %853, ptr %3, align 4
  %854 = load i32, ptr %3, align 4
  %855 = add nsw i32 %854, 425
  store i32 %855, ptr %3, align 4
  %856 = load i32, ptr %3, align 4
  %857 = add nsw i32 %856, 426
  store i32 %857, ptr %3, align 4
  %858 = load i32, ptr %3, align 4
  %859 = add nsw i32 %858, 427
  store i32 %859, ptr %3, align 4
  %860 = load i32, ptr %3, align 4
  %861 = add nsw i32 %860, 428
  store i32 %861, ptr %3, align 4
  %862 = load i32, ptr %3, align 4
  %863 = add nsw i32 %862, 429
  store i32 %863, ptr %3, align 4
  %864 = load i32, ptr %3, align 4
  %865 = add nsw i32 %864, 430
  store i32 %865, ptr %3, align 4
  %866 = load i32, ptr %3, align 4
  %867 = add nsw i32 %866, 431
  store i32 %867, ptr %3, align 4
  %868 = load i32, ptr %3, align 4
  %869 = add nsw i32 %868, 432
  store i32 %869, ptr %3, align 4
  %870 = load i32, ptr %3, align 4
  %871 = add nsw i32 %870, 433
  store i32 %871, ptr %3, align 4
  %872 = load i32, ptr %3, align 4
  %873 = add nsw i32 %872, 434
  store i32 %873, ptr %3, align 4
  %874 = load i32, ptr %3, align 4
  %875 = add nsw i32 %874, 435
  store i32 %875, ptr %3, align 4
  %876 = load i32, ptr %3, align 4
  %877 = add nsw i32 %876, 436
  store i32 %877, ptr %3, align 4
  %878 = load i32, ptr %3, align 4
  %879 = add nsw i32 %878, 437
  store i32 %879, ptr %3, align 4
  %880 = load i32, ptr %3, align 4
  %881 = add nsw i32 %880, 438
  store i32 %881, ptr %3, align 4
  %882 = load i32, ptr %3, align 4
  %883 = add nsw i32 %882, 439
  store i32 %883, ptr %3, align 4
  %884 = load i32, ptr %3, align 4
  %885 = add nsw i32 %884, 440
  store i32 %885, ptr %3, align 4
  %886 = load i32, ptr %3, align 4
  %887 = add nsw i32 %886, 441
  store i32 %887, ptr %3, align 4
  %888 = load i32, ptr %3, align 4
  %889 = add nsw i32 %888, 442
  store i32 %889, ptr %3, align 4
  %890 = load i32, ptr %3, align 4
  %891 = add nsw i32 %890, 443
  store i32 %891, ptr %3, align 4
  %892 = load i32, ptr %3, align 4
  %893 = add nsw i32 %892, 444
  store i32 %893, ptr %3, align 4
  %894 = load i32, ptr %3, align 4
  %895 = add nsw i32 %894, 445
  store i32 %895, ptr %3, align 4
  %896 = load i32, ptr %3, align 4
  %897 = add nsw i32 %896, 446
  store i32 %897, ptr %3, align 4
  %898 = load i32, ptr %3, align 4
  %899 = add nsw i32 %898, 447
  store i32 %899, ptr %3, align 4
  %900 = load i32, ptr %3, align 4
  %901 = add nsw i32 %900, 448
  store i32 %901, ptr %3, align 4
  %902 = load i32, ptr %3, align 4
  %903 = add nsw i32 %902, 449
  store i32 %903, ptr %3, align 4
  %904 = load i32, ptr %3, align 4
  %905 = add nsw i32 %904, 450
  store i32 %905, ptr %3, align 4
  %906 = load i32, ptr %3, align 4
  %907 = add nsw i32 %906, 451
  store i32 %907, ptr %3, align 4
  %908 = load i32, ptr %3, align 4
  %909 = add nsw i32 %908, 452
  store i32 %909, ptr %3, align 4
  %910 = load i32, ptr %3, align 4
  %911 = add nsw i32 %910, 453
  store i32 %911, ptr %3, align 4
  %912 = load i32, ptr %3, align 4
  %913 = add nsw i32 %912, 454
  store i32 %913, ptr %3, align 4
  %914 = load i32, ptr %3, align 4
  %915 = add nsw i32 %914, 455
  store i32 %915, ptr %3, align 4
  %916 = load i32, ptr %3, align 4
  %917 = add nsw i32 %916, 456
  store i32 %917, ptr %3, align 4
  %918 = load i32, ptr %3, align 4
  %919 = add nsw i32 %918, 457
  store i32 %919, ptr %3, align 4
  %920 = load i32, ptr %3, align 4
  %921 = add nsw i32 %920, 458
  store i32 %921, ptr %3, align 4
  %922 = load i32, ptr %3, align 4
  %923 = add nsw i32 %922, 459
  store i32 %923, ptr %3, align 4
  %924 = load i32, ptr %3, align 4
  %925 = add nsw i32 %924, 460
  store i32 %925, ptr %3, align 4
  %926 = load i32, ptr %3, align 4
  %927 = add nsw i32 %926, 461
  store i32 %927, ptr %3, align 4
  %928 = load i32, ptr %3, align 4
  %929 = add nsw i32 %928, 462
  store i32 %929, ptr %3, align 4
  %930 = load i32, ptr %3, align 4
  %931 = add nsw i32 %930, 463
  store i32 %931, ptr %3, align 4
  %932 = load i32, ptr %3, align 4
  %933 = add nsw i32 %932, 464
  store i32 %933, ptr %3, align 4
  %934 = load i32, ptr %3, align 4
  %935 = add nsw i32 %934, 465
  store i32 %935, ptr %3, align 4
  %936 = load i32, ptr %3, align 4
  %937 = add nsw i32 %936, 466
  store i32 %937, ptr %3, align 4
  %938 = load i32, ptr %3, align 4
  %939 = add nsw i32 %938, 467
  store i32 %939, ptr %3, align 4
  %940 = load i32, ptr %3, align 4
  %941 = add nsw i32 %940, 468
  store i32 %941, ptr %3, align 4
  %942 = load i32, ptr %3, align 4
  %943 = add nsw i32 %942, 469
  store i32 %943, ptr %3, align 4
  %944 = load i32, ptr %3, align 4
  %945 = add nsw i32 %944, 470
  store i32 %945, ptr %3, align 4
  %946 = load i32, ptr %3, align 4
  %947 = add nsw i32 %946, 471
  store i32 %947, ptr %3, align 4
  %948 = load i32, ptr %3, align 4
  %949 = add nsw i32 %948, 472
  store i32 %949, ptr %3, align 4
  %950 = load i32, ptr %3, align 4
  %951 = add nsw i32 %950, 473
  store i32 %951, ptr %3, align 4
  %952 = load i32, ptr %3, align 4
  %953 = add nsw i32 %952, 474
  store i32 %953, ptr %3, align 4
  %954 = load i32, ptr %3, align 4
  %955 = add nsw i32 %954, 475
  store i32 %955, ptr %3, align 4
  %956 = load i32, ptr %3, align 4
  %957 = add nsw i32 %956, 476
  store i32 %957, ptr %3, align 4
  %958 = load i32, ptr %3, align 4
  %959 = add nsw i32 %958, 477
  store i32 %959, ptr %3, align 4
  %960 = load i32, ptr %3, align 4
  %961 = add nsw i32 %960, 478
  store i32 %961, ptr %3, align 4
  %962 = load i32, ptr %3, align 4
  %963 = add nsw i32 %962, 479
  store i32 %963, ptr %3, align 4
  %964 = load i32, ptr %3, align 4
  %965 = add nsw i32 %964, 480
  store i32 %965, ptr %3, align 4
  %966 = load i32, ptr %3, align 4
  %967 = add nsw i32 %966, 481
  store i32 %967, ptr %3, align 4
  %968 = load i32, ptr %3, align 4
  %969 = add nsw i32 %968, 482
  store i32 %969, ptr %3, align 4
  %970 = load i32, ptr %3, align 4
  %971 = add nsw i32 %970, 483
  store i32 %971, ptr %3, align 4
  %972 = load i32, ptr %3, align 4
  %973 = add nsw i32 %972, 484
  store i32 %973, ptr %3, align 4
  %974 = load i32, ptr %3, align 4
  %975 = add nsw i32 %974, 485
  store i32 %975, ptr %3, align 4
  %976 = load i32, ptr %3, align 4
  %977 = add nsw i32 %976, 486
  store i32 %977, ptr %3, align 4
  %978 = load i32, ptr %3, align 4
  %979 = add nsw i32 %978, 487
  store i32 %979, ptr %3, align 4
  %980 = load i32, ptr %3, align 4
  %981 = add nsw i32 %980, 488
  store i32 %981, ptr %3, align 4
  %982 = load i32, ptr %3, align 4
  %983 = add nsw i32 %982, 489
  store i32 %983, ptr %3, align 4
  %984 = load i32, ptr %3, align 4
  %985 = add nsw i32 %984, 490
  store i32 %985, ptr %3, align 4
  %986 = load i32, ptr %3, align 4
  %987 = add nsw i32 %986, 491
  store i32 %987, ptr %3, align 4
  %988 = load i32, ptr %3, align 4
  %989 = add nsw i32 %988, 492
  store i32 %989, ptr %3, align 4
  %990 = load i32, ptr %3, align 4
  %991 = add nsw i32 %990, 493
  store i32 %991, ptr %3, align 4
  %992 = load i32, ptr %3, align 4
  %993 = add nsw i32 %992, 494
  store i32 %993, ptr %3, align 4
  %994 = load i32, ptr %3, align 4
  %995 = add nsw i32 %994, 495
  store i32 %995, ptr %3, align 4
  %996 = load i32, ptr %3, align 4
  %997 = add nsw i32 %996, 496
  store i32 %997, ptr %3, align 4
  %998 = load i32, ptr %3, align 4
  %999 = add nsw i32 %998, 497
  store i32 %999, ptr %3, align 4
  %1000 = load i32, ptr %3, align 4
  %1001 = add nsw i32 %1000, 498
  store i32 %1001, ptr %3, align 4
  %1002 = load i32, ptr %3, align 4
  %1003 = add nsw i32 %1002, 499
  store i32 %1003, ptr %3, align 4
  %1004 = load i32, ptr %3, align 4
  %1005 = load i32, ptr %2, align 4
  %1006 = add nsw i32 %1004, %1005
  ret i32 %1006
}

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = call i32 @big_func(i32 noundef 42)
  ret i32 %2
}

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 15, i32 5]}
!1 = !{i32 1, !"wchar_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 1}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"Homebrew clang version 21.1.8"}

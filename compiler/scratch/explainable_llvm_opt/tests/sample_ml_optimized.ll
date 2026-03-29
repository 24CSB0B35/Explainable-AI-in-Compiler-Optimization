; ModuleID = '/Users/jaswanth/Documents/CD_project/compiler/scratch/explainable_llvm_opt/src/analysis/../../tests/sample_ml_optimized_injected.ll'
source_filename = "example.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline
define dso_local i32 @small_function(i32 %a, i32 %b) #0 {
entry:
  %add = add nsw i32 %b, %a
  ret i32 %add
}

; Function Attrs: noinline
define dso_local i32 @large_recursive_function(i32 %n) #0 {
entry:
  %cmp = icmp eq i32 %n, 0
  br i1 %cmp, label %return, label %recurse

recurse:                                          ; preds = %entry
  %sub = sub nsw i32 %n, 1
  %call = call i32 @large_recursive_function(i32 %sub)
  %add = add nsw i32 %call, %n
  br label %return

return:                                           ; preds = %recurse, %entry
  %retval.0 = phi i32 [ 0, %entry ], [ %add, %recurse ]
  ret i32 %retval.0
}

attributes #0 = { noinline }
